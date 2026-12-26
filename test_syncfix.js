/* Offline unit tests. Not a simulation of Max's audio engine. */
const fs=require('fs'), vm=require('vm'), a=require('assert'), path=require('path');
let messages=[];
const state={chain:[11,12,99],lat:{11:80,12:20},fail:false};
function LiveAPI(cb,p) {
  const id=p==='this_device'?99:Number(p.split(' ')[1]);
  this.id=id;
  this.get=function(k) {
    if(state.fail) throw Error("unavailable");
    if (k==='canonical_parent' && id===99) return ['id',1];
    if (k==='devices' && id===1) return state.chain.flatMap(x=>['id',x]);
    if (k==='latency_in_ms' && id in state.lat) return [state.lat[id]];
    throw Error('invalid property '+k);
  };
}
const c=vm.createContext({outlet:(...v)=>messages.push(v),LiveAPI,post:()=>{}});
vm.runInContext(fs.readFileSync(path.join(__dirname,'funkmastabuzz_syncfix_v02.js'),'utf8'),c);
function near(got,expected){a.ok(Math.abs(got-expected)<1e-7,`got ${got}, expected ${expected}`);}
function sync(raw,local,bpm,running=1) {
  messages=[];
  c.hostticks(raw);c.localticks(local);c.hosttempo(bpm);c.sfplay(running);c.step();
  return messages.slice();
}
function pos(m){const found=m.find(e=>e[0]===1);return found?found[1]:undefined;}
function display(m,tag){const found=m.find(e=>e[0]===2&&e[1]===tag);return found?found[2]:undefined;}

// Before initialisation, clock polling must not emit transport commands.
c.hostticks(960);c.localticks(960);c.hosttempo(120);c.sfplay(1);c.step();
a.equal(messages.length,0);
c.sfinit();near(c.localMs,100);
a.ok(messages.some(e=>e[0]===2&&e[1]==="scriptready"&&e[2]===1),"readiness handshake");
c.messagename="hostplay"; c.anything(1); a.equal(c.hostRunning,1);
c.messagename="sfplay"; c.anything(0); a.equal(c.hostRunning,0);
near(c.ticksForMs(100,174),139.2);
let m=sync(4800,4800,174);
near(pos(m),4660.8); near(display(m,'applied'),-100);
a.ok(m.some(e=>e[0]===0&&e[1]===1));
m=sync(4808,4668.8,174);a.equal(pos(m),undefined,"No repeated hard seek when aligned");
c.adjust(10);m=sync(5000,4860.8,174);near(pos(m),4846.88);
c.adjust(0);c.compensate(0);m=sync(5000,4846.88,174);near(pos(m),5000);
c.compensate(1);c.automode(0);c.adjust(100);
m=sync(1000,999,120);near(pos(m),904);
m=sync(120,904,120);near(pos(m),24); // backward seek / loop
m=sync(0,24,120);near(pos(m),0);a.ok(m.some(e=>e[0]===0&&e[1]===0));
m=sync(200,0,120);near(pos(m),104);a.ok(m.some(e=>e[0]===0&&e[1]===1));
m=sync(200,104,120,0);near(pos(m),104);a.ok(m.some(e=>e[0]===0&&e[1]===0));
m=sync(200,104,174,1);near(pos(m),60.8);a.ok(m.some(e=>e[0]===0&&e[1]==="tempo"&&e[2]===174));
c.adjust(0);c.automode(1);state.lat[12]=50;c.scan();near(c.localMs,130);
m=sync(1000,990,120);near(pos(m),875.2);
state.fail=true;c.scan();a.equal(c.localMs,null);c.adjust(25);
m=sync(1000,875.2,120);near(pos(m),976);
state.fail=false;state.chain=[99,11,12];c.scan();near(c.localMs,0);
state.chain=[11,12];c.scan();a.equal(c.localMs,null);
console.log("PASS: 174 BPM offset, local latency sum, manual trim, on/off, bounded startup, resume, loop/seek, stop, tempo change, missing API fallback, and device order.");
