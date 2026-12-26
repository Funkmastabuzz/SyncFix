"""Generate original Max patcher and experimental AMXD container.
Packaging layout: public py2max AMXD implementation notes.
No contents of the uploaded Cableguys device are reused.
"""
import json, struct, time, pathlib, copy
HERE=pathlib.Path(__file__).parent
NAME="Funkmastabuzz SyncFix 0.2"
boxes=[]; lines=[]; ids={}; parameters={}
def box(key,cls,rect,*,text=None,io=(1,1),types=None,pres=None,**kw):
    num=f"obj-{len(boxes)+1}"; ids[key]=num
    x={"id":num,"maxclass":cls,"numinlets":io[0],"numoutlets":io[1],
       "patching_rect":list(rect)}
    if io[1]: x["outlettype"]=types or [""]*io[1]
    if text is not None: x["text"]=text
    if pres is not None: x.update(presentation=1,presentation_rect=list(pres))
    x.update(kw); boxes.append({"box":x}); return x
def obj(k,txt,x,y,w=105,io=(1,1),types=None,**kw):
    return box(k,"newobj",(x,y,w,22),text=txt,io=io,types=types,**kw)
def msg(k,txt,x,y,w=80):
    return box(k,"message",(x,y,w,22),text=txt,io=(2,1),types=[""])
def connect(a,ao,b,bi=0,order=None):
    ln={"source":[ids[a],ao],"destination":[ids[b],bi]}
    if order is not None: ln["order"]=order
    lines.append({"patchline":ln})
BG=[0.086,0.071,0.125,1]; WHITE=[0.94,0.94,0.97,1]; DIM=[0.70,0.66,0.77,1]
CYAN=[0.35,0.91,0.87,1]; PINK=[0.97,0.48,0.80,1]
def label(k,txt,pres,*,size=10,color=DIM,bold=False):
    return box(k,"comment",(10,20+len(boxes)*20,300,20),text=txt,io=(1,0),pres=pres,
               fontsize=size,textcolor=color,fontface=1 if bold else 0,ignoreclick=1)
def button(k,txt,pres):
    box(k,"textbutton",(20,30+len(boxes)*25,112,22),text=txt,io=(1,3),
        types=["bang","","int"],pres=pres,mode=0,outputmode=1,texton=txt,
        bgcolor=[.18,.16,.25,1],bgoncolor=[.28,.40,.42,1],textcolor=WHITE,fontsize=10,
        rounded=4)
def toggle(k,name,short,init,pres):
    b=box(k,"live.toggle",(185,30+len(boxes)*25,18,18),io=(1,1),types=[""],
          pres=pres,parameter_enable=1,varname=k,
          activebgoncolor=CYAN,activebgcolor=[.22,.19,.28,1],
          saved_attribute_attributes={"valueof":{"parameter_longname":name,"parameter_shortname":short,
            "parameter_type":2,"parameter_enum":["Off","On"],"parameter_mmin":0,"parameter_mmax":1,
            "parameter_initial_enable":1,"parameter_initial":[init]}})
    parameters[b["id"]]=[name,short,0]
def readout(k,pres,initial=-1,integer=False):
    cls="number" if integer else "flonum"
    box(k,cls,(330,30+len(boxes)*23,80,22),io=(1,2),types=["int" if integer else "float","bang"],
        pres=pres,ignoreclick=1,fontsize=10,bgcolor=[.12,.10,.17,1],textcolor=WHITE,
        triangle=0,format=0)
def prepend(k,tag,x,y): obj(k,"prepend "+tag,x,y,130)

# UI compact 640 x 169.
box("bg","panel",(10,10,640,169),io=(1,0),pres=(0,0,640,169),background=1,
    bgcolor=BG,border=0,rounded=0,ignoreclick=1)
label("brand","FUNKMASTABUZZ", (12,5,185,14),size=9,color=PINK,bold=True)
label("title","SyncFix",(11,17,160,30),size=23,color=WHITE,bold=True)
label("version","0.2  /  CLOCK HOST",(12,47,180,14),size=9,color=CYAN)
button("load","Load VST…",(12,72,88,23))
button("edit","Open editor",(104,72,84,23))
toggle("process","Process hosted effect","Process",0,(12,104,15,15))
label("processlabel","Process effect",(32,101,136,21),color=WHITE)
label("safety","Off = dry stereo",(12,123,170,16))
button("unload","Unload",(12,143,67,20))
label("field1","AUTO LOCAL",(208,9,94,15),color=CYAN,bold=True)
toggle("auto","Automatic local compensation","Auto",1,(208,30,15,15))
label("autolabel","Auto",(227,27,55,20),color=WHITE)
label("field2","Detected ms",(208,51,101,14))
readout("detected",(208,68,96,22))
label("unknown","−1 = unavailable",(208,93,104,15),size=9)
button("scan","Scan now",(208,113,96,20))
label("field3","MANUAL / TRIM",(321,9,128,15),color=PINK,bold=True)
box("manual","live.numbox",(315,510,102,24),io=(1,2),types=["","float"],pres=(321,29,115,23),
    parameter_enable=1,varname="manual",fontsize=11,
    saved_attribute_attributes={"valueof":{"parameter_longname":"Manual offset ms",
    "parameter_shortname":"Offset","parameter_type":0,"parameter_mmin":-2000.0,"parameter_mmax":2000.0,
    "parameter_initial_enable":1,"parameter_initial":[0.0],"parameter_unitstyle":0}})
parameters[ids["manual"]]=["Manual offset ms","Offset",0]
label("manualhint","Add delay (+) / reduce (−)",(321,55,141,16),size=9)
label("appliedlabel","Clock shift ms",(321,74,122,15))
readout("applied",(321,92,115,22))
toggle("comp","Apply clock correction","Correct",1,(321,119,15,15))
label("complabel","Apply offset",(341,116,108,21),color=WHITE)
label("field4","SYNC / HOST",(472,9,157,15),color=CYAN,bold=True)
label("bpmtext","BPM",(472,31,53,14))
readout("bpm",(534,29,91,21))
label("errortext","Drift ms",(472,56,60,14))
readout("error",(534,54,91,21))
label("vsttext","VST latency (samples)",(472,78,153,15))
readout("vstlat",(472,96,82,21),integer=True)
button("query","Query",(558,96,67,21))
button("resync","Resync clock",(472,121,153,20))
label("scanstatus","Waiting for scan",(208,139,416,14),size=9,color=DIM)
label("clockstatus","Waiting for JavaScript READY",(208,151,416,15),size=9,color=CYAN)

# Infrastructure / audio. Dry is initial independent of plugin host.
obj("in","plugin~",20,725,72,io=(2,2),types=["signal","signal"])
obj("vst","vst~ 2 2 @prefer VST3 @transport #0_syncfix @legacytransport 0 @bypass 1 @autosave 1",
    170,770,520,io=(2,8),types=["signal","signal","","","","","",""])
obj("sl","selector~ 2 1 @ramptime 5",20,825,142,io=(3,1),types=["signal"])
obj("sr","selector~ 2 1 @ramptime 5",175,825,142,io=(3,1),types=["signal"])
obj("out","plugout~",95,875,75,io=(2,2),types=["signal","signal"])
for i,s in enumerate(["sl","sr"]):
    connect("in",i,s,1);connect("in",i,"vst",i);connect("vst",i,s,2);connect(s,0,"out",i)
obj("proc_split","t i i",330,725,55,io=(1,2),types=["int","int"])
obj("proc_sel","+ 1",330,750,45);obj("proc_byp","== 0",395,750,45);prepend("proc_msg","bypass",465,725)
connect("process",0,"proc_split");connect("proc_split",1,"proc_byp");connect("proc_byp",0,"proc_msg");connect("proc_msg",0,"vst")
connect("proc_split",0,"proc_sel");connect("proc_sel",0,"sl",0,0);connect("proc_sel",0,"sr",0,1)
# Load or unload always switches to dry before opening/removing the hosted plugin.
obj("loadtrig","t b b",730,710,55,io=(1,2),types=["bang","bang"]);msg("dry","0",800,740,29);msg("plug","plug",730,740,50)
connect("load",1,"loadtrig");connect("loadtrig",1,"dry");connect("dry",0,"process");connect("loadtrig",0,"plug");connect("plug",0,"vst")
obj("unloadtrig","t b b",870,710,55,io=(1,2),types=["bang","bang"]);msg("drop","drop",870,740,50)
connect("unload",1,"unloadtrig");connect("unloadtrig",1,"dry");connect("unloadtrig",0,"drop");connect("drop",0,"vst")
# Clear stale hosted latency on load/unload.
msg("unknownVst","set -1",823,805,55);connect("dry",0,"unknownVst",0,1);connect("unknownVst",0,"vstlat")
obj("edittrig","t b",730,835,40);msg("open","open",785,835,55);connect("edit",1,"edittrig");connect("edittrig",0,"open");connect("open",0,"vst")
obj("querytrig","t b",860,835,40);msg("getlat","get -10",915,835,70)
connect("query",1,"querytrig");connect("querytrig",0,"getlat");connect("getlat",0,"vst")
obj("latroute","route -10",730,870,95,io=(1,2));prepend("vstset","set",850,870)
connect("vst",3,"latroute");connect("latroute",0,"vstset");connect("vstset",0,"vstlat")
# Use a 12 ms polling loop. Query the two clock snapshots in sequence BEFORE step.
obj("live","live.thisdevice",20,930,105,io=(1,3),types=["bang","int","int"])
obj("defer","deferlow",145,930,75)
# Initialise JS only after the Live device is ready. The polling metros are
# triggered solely by the script's scriptready handshake, never by load alone.
obj("inittrig","t b b",245,930,75,io=(1,2),types=["bang","bang"])
msg("stopmetro","0",325,930,35)
obj("initdelay","delay 200",365,930,85,io=(2,1),types=["bang"])
msg("init","sfinit",460,930,55)
obj("readytrig","t b b b b b",530,970,110,io=(1,5),types=["bang"]*5)
msg("start","1",445,980,35)
connect("live",0,"defer");connect("defer",0,"inittrig")
connect("inittrig",1,"stopmetro");connect("inittrig",0,"initdelay");connect("initdelay",0,"init")
for index,key in [(4,"auto"),(3,"manual"),(2,"comp"),(1,"process")]:
    msg("read_"+key,"outputvalue",560+(4-index)*108,1000,94)
    connect("readytrig",index,"read_"+key);connect("read_"+key,0,key)
connect("readytrig",0,"start")
obj("met","qmetro 12",20,980,90,io=(2,1),types=["bang"]);obj("scanmet","qmetro 1000",135,980,100,io=(2,1),types=["bang"])
connect("start",0,"met",0,0);connect("start",0,"scanmet",0,1)
connect("stopmetro",0,"met",0,0);connect("stopmetro",0,"scanmet",0,1)
obj("poll","t b b b",20,1020,65,io=(1,3),types=["bang"]*3)
obj("host","transport",160,1060,110,io=(2,9),types=["int","int","float","float","float","list","int","float","list"])
obj("local","transport @name #0_syncfix @clocksource internal",420,1060,340,io=(2,9),
    types=["int","int","float","float","float","list","int","float","list"])
msg("step","step",20,1060,55);connect("met",0,"poll");connect("poll",2,"local");connect("poll",1,"host");connect("poll",0,"step")
obj("js","js funkmastabuzz_syncfix_v02.js",320,1245,235,io=(1,3),
    saved_object_attributes={"filename":"funkmastabuzz_syncfix_v02.js","parameter_enable":0})
connect("step",0,"js");connect("init",0,"js");connect("js",0,"local");connect("js",1,"local",1)
for o,tag,x,y in [(4,"hosttempo",20,1100),(5,"hostsig",160,1100),(6,"sfplay",300,1100),(7,"hostticks",440,1100)]:
    prepend(tag,tag,x,y);connect("host",o,tag);connect(tag,0,"js")
prepend("loc","localticks",600,1100);connect("local",7,"loc");connect("loc",0,"js")
for k,tag,x in [("auto","automode",20),("manual","adjust",160),("comp","compensate",300)]:
    prepend(k+"pre",tag,x,1150);connect(k,0,k+"pre");connect(k+"pre",0,"js")
for k in ["scan","resync"]:
    obj(k+"trig","t b",455 if k=="scan" else 605,1150,45)
    msg(k+"msg",k,515 if k=="scan" else 665,1150,60)
    connect(k,1,k+"trig");connect(k+"trig",0,k+"msg");connect(k+"msg",0,"js")
connect("scanmet",0,"scanmsg");
# UI messages. The route is strictly separate from the audio and transport.
tags=["detected","applied","bpm","error","scanstatus","clockstatus"]
obj("display","route "+" ".join(tags)+" scriptready",320,1290,500,io=(1,8))
connect("js",2,"display");connect("display",6,"readytrig")
for i,k in enumerate(tags):
    prepend("set_"+k,"set",10+i*140,1335);connect("display",i,"set_"+k);connect("set_"+k,0,k)
msg("initialreadout","set -1",875,965,60);connect("live",0,"initialreadout");connect("initialreadout",0,"vstlat")
# This comment is visible only in edit mode.
box("editnote","comment",(20,1375,800,42),text="SyncFix experimental. This is a local clock wrapper, not a Live host patch. See README before use. Leave hosting zero-reported-latency effects for the initial test.",io=(1,0),linecount=2)

# Present the same compact UI in edit mode and place the patching graph below it.
for wrapper in boxes:
    b=wrapper["box"]
    if "presentation_rect" in b: b["patching_rect"]=list(b["presentation_rect"])
    else: b["patching_rect"][1]-=490
# Normalize explicit fan-out ordering where relevant; use natural order for UI-only branches.
for z in lines:
    ln=z["patchline"]
    if ln["source"]==[ids["dry"],0] and ln["destination"]==[ids["process"],0]: ln["order"]=0
for z in lines:
    ln=z["patchline"]
    if ln["source"]==[ids["live"],0]:
        ln["order"]=0 if ln["destination"][0]==ids["initialreadout"] else 1

stamp=int(time.time())+2082844800
patch={"fileversion":1,"appversion":{"major":9,"minor":1,"revision":0,"architecture":"x64","modernui":1},
       "classnamespace":"box","rect":[80.0,80.0,1080.0,900.0],
       "openrect":[0.0,0.0,640.0,169.0],"openrectmode":0,"openinpresentation":1,
       "default_fontsize":11.0,"default_fontname":"Arial","gridsize":[8.0,8.0],"devicewidth":640.0,
       "boxes":boxes,"lines":lines,"parameters":{**parameters,"parameterbanks":{},"inherited_shortname":1},
       "latency":0,"autosave":0,
       "dependency_cache":[{"name":"funkmastabuzz_syncfix_v02.js","type":"TEXT","implicit":1,"patcherrelativepath":"."}]}
root={"patcher":patch}
(HERE/(NAME+".maxpat")).write_text(json.dumps(root,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
# AMXD container with one packed original JS resource. The resource directory
# layout is the standard chunk framing observed in the user-provided AMXD;
# no vendor data, code, or binary dependencies are copied.
# Include the loose source too as a fallback for editing in Max.
amxd=copy.deepcopy(root)
amxd["patcher"]["project"]={"version":1,"creationdate":stamp,"modificationdate":stamp,
 "viewrect":[0.,0.,300.,500.],"autoorganize":1,"hideprojectwindow":1,"showdependencies":1,"autolocalize":0,
 "contents":{"patchers":{}},"layout":{},"searchpath":{},"detailsvisible":0,"amxdtype":0x61616161,
 "readonly":0,"devpathtype":0,"devpath":".","sortmode":0,"viewmode":0,"includepackages":0}
payload=json.dumps(amxd,ensure_ascii=False,indent=2).encode("utf-8")+b"\0"
be=lambda n:struct.pack(">I",n)
def chunk(tag,p):return tag+be(len(p)+8)+p
script_name="funkmastabuzz_syncfix_v02.js"
script=(HERE/script_name).read_bytes()
def entry(kind,name,size,offset,flags):
    fname=name.encode("utf-8")+b"\0"
    fname+=b"\0"*((-len(fname))%4)
    return chunk(b"dire",chunk(b"type",kind)+chunk(b"fnam",fname)+
        chunk(b"sz32",be(size))+chunk(b"of32",be(offset))+
        chunk(b"vers",be(0))+chunk(b"flag",be(flags))+chunk(b"mdat",be(stamp)))
trailer=chunk(b"dlst",entry(b"JSON",NAME+".amxd",len(payload),16,17)+
              entry(b"TEXT",script_name,len(script),16+len(payload),0))
inner=b"mx@c"+be(16)+be(0)+be(16+len(payload)+len(script))+payload+script+trailer
# Frozen-style metadata chunk (4-byte payload, value 7); the payload and both
# dependency entries are generated entirely from our source.
out=b"ampf"+struct.pack("<I",4)+b"aaaa"+b"meta"+struct.pack("<II",4,7)+b"ptch"+struct.pack("<I",len(inner))+inner
(HERE/(NAME+".amxd")).write_bytes(out)
print("Built",len(boxes),"objects,",len(lines),"connections,",len(out),"AMXD bytes, embedded",len(script),"script bytes")
