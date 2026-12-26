/* Funkmastabuzz SyncFix 0.2 — original experimental Max for Live clock controller.
   No Cableguys code or communication protocol is used. */
autowatch = 0;
inlets = 1;
outlets = 3;

// outlet 0: named transport control (tempo, timesig, running)
// outlet 1: named transport position (raw 480 PPQ ticks)
// outlet 2: display messages
var PPQ = 480;
var bpm = 120, hostPos = 0, localPos = 0, hostRunning = 0;
var meterN = 4, meterD = 4;
var seenBpm = false, seenHost = false, seenLocal = false, seenRun = false;
var autoEnabled = true, correctionEnabled = true, manualMs = 0;
var lastScanError = "";
var localMs = null, sourceLabel = "Waiting for latency scan";
var lastBpm = null, lastSig = "", localRunning = null, lastOffset = null;
var lastHostPos = null, forced = true, ready = false;
var lastUi = 0, lastStatus = "", lastUiOffset = null;

function hostticks(v) {
    v = Number(v);
    if (isFinite(v)) { hostPos = v; seenHost = true; }
}
function localticks(v) {
    v = Number(v);
    if (isFinite(v)) { localPos = v; seenLocal = true; }
}
function hosttempo(v) {
    v = Number(v);
    if (isFinite(v) && v > 0 && v <= 999) { bpm = v; seenBpm = true; }
}
function sfplay(v) { hostRunning = Number(v) ? 1 : 0; seenRun = true; }
function hostplay(v) { sfplay(v); } // fallback for an older patch message
function loadbang() {
    post("[Funkmastabuzz SyncFix 0.2] Clock script loaded.\n");
}
var notedUnknown = {};
function anything() {
    var m = String(messagename);
    // Explicit fallback dispatch avoids an unrecognised selector causing repeated errors.
    switch (m) {
        case "hostplay": case "sfplay": sfplay(arguments[0]); break;
        case "hostticks": hostticks(arguments[0]); break;
        case "localticks": localticks(arguments[0]); break;
        case "hosttempo": hosttempo(arguments[0]); break;
        case "hostsig": hostsig(arguments[0],arguments[1]); break;
        case "automode": automode(arguments[0]); break;
        case "compensate": compensate(arguments[0]); break;
        case "adjust": adjust(arguments[0]); break;
        case "resync": resync(); break;
        case "scan": scan(); break;
        case "step": step(); break;
        case "sfinit": case "init": sfinit(); break;
        default:
            if (!notedUnknown[m]) {
                notedUnknown[m] = true;
                post("[SyncFix 0.2] Unknown message: "+m+"\n");
            }
    }
}
function hostsig(n,d) {
    n = Number(n); d = Number(d);
    if (n >= 1 && d >= 1 && n <= 64 && d <= 64) {
        meterN = Math.round(n); meterD = Math.round(d);
    }
}
function automode(v) { autoEnabled = Number(v) !== 0; forced = true; showScan(); }
function compensate(v) { correctionEnabled = Number(v) !== 0; forced = true; }
function adjust(v) {
    v = Number(v);
    if (isFinite(v)) { manualMs = Math.max(-2000,Math.min(2000,v)); forced = true; }
}
function resync() { forced = true; }

function offsetMs() {
    // Positive upstream delay -> shift the supplied musical playhead BACK.
    if (!correctionEnabled) return 0;
    return (autoEnabled && localMs !== null ? localMs : 0) + manualMs;
}
function ticksForMs(ms, tempo) { return ms * tempo * PPQ / 60000; }
function correctedTicks(raw, ms, tempo) { return raw - ticksForMs(ms,tempo); }
function sfinit() {
    ready = true;
    forced = true;
    lastStatus = "JavaScript ready / waiting for transport";
    outlet(2,"clockstatus",lastStatus);
    post("[Funkmastabuzz SyncFix 0.2] Clock script READY; starting transport polling.\n");
    // Start/stop state is read again after the Max patch receives the handshake.
    seenBpm = seenHost = seenLocal = seenRun = false;
    lastBpm = null; lastSig = ""; localRunning = null; lastOffset = null;
    lastHostPos = null;
    scan();
    outlet(2,"scriptready",1);
}
function init() { sfinit(); }
function step() {
    if (!ready) return;
    if (!seenBpm || !seenHost || !seenLocal || !seenRun) {
        if (lastStatus !== "Waiting for Live transport") {
            lastStatus = "Waiting for Live transport";
            outlet(2,"clockstatus",lastStatus);
        }
        return;
    }
    var offset = offsetMs();
    var targetRaw = correctedTicks(hostPos,offset,bpm);
    // Max's independent transport may not support negative PPQ reliably.
    // Hold at zero until the corrected song time enters the timeline.
    var target = Math.max(0,targetRaw);
    var play = hostRunning && targetRaw >= 0 ? 1 : 0;
    var rate = ticksForMs(1,bpm);
    var errorMs = (target-localPos)/rate;
    var sig = meterN + "/" + meterD;
    var newTempo = lastBpm === null || Math.abs(lastBpm-bpm)>0.0001;
    var newSig = sig !== lastSig;
    var transportChange = localRunning !== play;
    var backJump = lastHostPos !== null && hostPos < lastHostPos - 0.5;
    var offsetChanged = lastOffset === null || Math.abs(lastOffset-offset)>0.0001;
    var jump = forced || newTempo || newSig || transportChange || backJump ||
        offsetChanged || Math.abs(errorMs) > (play ? 6 : 1.5);
    if (newSig) { outlet(0,"timesig",meterN,meterD); lastSig = sig; }
    if (newTempo) { outlet(0,"tempo",bpm); lastBpm = bpm; }
    // Stop the LOCAL clock before seeking on a stop / pre-roll. Never control Live.
    if (transportChange && !play) outlet(0,0);
    if (jump) outlet(1,target);
    if (transportChange && play) outlet(0,1);
    localRunning = play;
    lastOffset = offset;
    lastHostPos = hostPos;
    forced = false;
    var status = !hostRunning ? "Stopped / clock ready" :
        targetRaw < 0 ? "Holding at start (negative corrected time)" :
        correctionEnabled ? "Corrected clock / experimental" : "Reference clock / offset off";
    var now = (new Date()).getTime();
    if (now-lastUi >= 100 || lastUiOffset !== offset || lastStatus !== status) {
        lastUi = now;
        lastUiOffset = offset;
        outlet(2,"bpm",bpm);
        outlet(2,"applied",-offset); // signed shift of position, in ms
        outlet(2,"error",errorMs);  // residual BEFORE next correction, not an audio measurement
        if (lastStatus !== status) outlet(2,"clockstatus",status);
        lastStatus = status;
    }
}

// Read-only Live API, same immediate device chain only.
// Do not silently report zero when latency data is unavailable.
function isArray(value) { return Object.prototype.toString.call(value) === "[object Array]"; }
function firstNumber(value) {
    if (isArray(value)) {
        if (value.length !== 1) throw new Error("Unexpected numeric response");
        value = value[0];
    }
    if (value === "" || value === null || typeof value === "undefined") throw new Error("Missing numeric response");
    var n = Number(value);
    if (!isFinite(n) || n < 0) throw new Error("Invalid numeric response");
    return n;
}
function ids(value) {
    var a = isArray(value) ? value : String(value).split(/\s+/);
    var r = [];
    for (var i=0; i+1<a.length; i++) {
        if (String(a[i]) === "id" && String(a[i+1]) !== "0") {
            r.push(String(a[i+1])); i++;
        }
    }
    return r;
}
function readLocalChain() {
    var self = new LiveAPI(null,"this_device");
    if (!self.id || String(self.id) === "0") throw new Error("Device not ready");
    var parents = ids(self.get("canonical_parent"));
    if (parents.length !== 1) throw new Error("Cannot resolve parent");
    var parent = new LiveAPI(null,"id "+parents[0]);
    var chain = ids(parent.get("devices"));
    var stop=-1;
    for(var j=0;j<chain.length;j++) if (chain[j]===String(self.id)) { stop=j; break; }
    if (stop < 0) throw new Error("Device not in parent chain");
    var sumMs=0;
    for (var i=0; i<stop; i++) {
        var dev = new LiveAPI(null,"id "+chain[i]);
        // Live can retain reported latency even for bypassed devices. Use actual
        // reported latency, not an assumption based on device active state.
        sumMs += firstNumber(dev.get("latency_in_ms"));
    }
    return {ms:sumMs,count:stop};
}
function scan() {
    if (!ready) return;
    var old = localMs;
    try {
        var data = readLocalChain();
        localMs = data.ms;
        lastScanError = "";
        sourceLabel = "Local chain: "+data.count+" preceding device(s); routing not included";
    } catch (err) {
        localMs = null;
        sourceLabel = "Auto unavailable; use manual offset";
        var errorText = String(err);
        if (errorText !== lastScanError) {
            post("[SyncFix 0.2] Latency scan unavailable: "+errorText+"\n");
            lastScanError=errorText;
        }
    }
    if (old !== localMs) forced = true;
    showScan();
}
function showScan() {
    outlet(2,"detected",localMs === null ? -1 : localMs);
    outlet(2,"scanstatus",autoEnabled ? sourceLabel : "Manual only (enter total upstream delay)");
}
