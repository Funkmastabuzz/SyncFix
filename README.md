# Funkmastabuzz SyncFix

**Community beta 0.2 — macOS testers wanted.**

SyncFix is an experimental Max for Live audio effect designed to address a specific Ableton Live timing limitation: the clock seen by some tempo-synchronised third-party effects after latency-inducing devices can be out of step with the audio they receive.

SyncFix hosts a compatible stereo VST effect and feeds it an offset transport position based on the preceding local device latency, with optional manual adjustment.

## Download and install

- **[Download the community beta ZIP](https://www.funkmastabuzz.com/downloads/Funkmastabuzz-SyncFix-Community-Beta.zip)** (includes the AMXD, JS dependency, editable Max patch, calibration audio and test instructions).
- [Official Funkmastabuzz website](https://www.funkmastabuzz.com/#syncfix)
- [START-HERE.txt](START-HERE.txt) — installation and safety notes
- [TEST-PROCEDURE.txt](TEST-PROCEDURE.txt) — controlled A/B/C timing test
- [TEST-REPORT.txt](TEST-REPORT.txt) — report template
- [TECHNICAL-NOTES.txt](TECHNICAL-NOTES.txt) — architecture and limitations

Use a disposable Live Set. Keep the AMXD and JS together. Max for Live is required. Stop playback before loading plugins and turn monitoring down. The effect you want to compensate must be loaded **inside** SyncFix, not placed after it.

## Compatibility and evidence

| Platform / effect | Status |
| --- | --- |
| Windows x64, Live 13 beta | Preliminary author playback tests |
| Cableguys VolumeShaper | Promising subjective result |
| Polyverse Gatekeeper | Promising subjective result |
| Apple Silicon Mac | Untested — volunteers wanted |
| Intel Mac | Untested — volunteers wanted |
| Live 12 and other versions | Untested |

No sample-accurate or independent measurements yet. Not a universal PDC fix: local latency only, compatible 2-in/2-out hosted VST effects, no native Ableton devices, auxiliary sidechains or arbitrary routing. The wrapper reports zero additional latency to Live; a hosted plug-in reporting its own latency can therefore create incorrect audio PDC. Export, recall, multiple instances, looping, automation and other configurations still need validation.

## Help test SyncFix

We particularly want reports from Apple Silicon and Intel Mac users. Please follow the supplied controlled test procedure and [open an issue](https://github.com/Funkmastabuzz/SyncFix/issues) with your OS, Live/Max versions, plugin/version, reported latency and measured before/after timing. Negative results are just as useful as positive ones.

Do not include private projects, license keys, or other personal details.

## Source and background

The original editable Max patch, clock JS, generator and offline checks are provided for inspection. This project was developed by Funkmastabuzz with AI-assisted coding. It is independent of Ableton, Cableguys and Polyverse and includes no third-party plug-in binaries or vendor device code.

Ableton's documented timing limitation: [Delay Compensation FAQ](https://help.ableton.com/hc/en-us/articles/209072409-Delay-Compensation-FAQ).

The separate experimental SyncFix Phase companion is not included. A software licence has not yet been selected; public availability does not grant an open-source licence.
