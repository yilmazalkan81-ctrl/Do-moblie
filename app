<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#0e5a63">
<meta name="apple-mobile-web-app-capable" content="yes">
<link rel="manifest" href="manifest.json">
<link rel="apple-touch-icon" href="icon.svg">
<title>Dr Mobile</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Atkinson+Hyperlegible:wght@400;700&family=Lexend:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{--bg:#f3f8fb;--card:#fff;--ink:#12234a;--mute:#52627a;--blue:#1d4ea8;--brand:#0b7a78;--brand-ink:#fff;--line:#c9d6d9;--warn:#b3341f;--amber:#8a5a00;--ok:#1d6b3a;--fs:18px}
[data-theme=dark]{--blue:#8db4ff;--bg:#0f1d20;--card:#172a2e;--ink:#e8f1f2;--mute:#a5bcc1;--brand:#5cc3cf;--brand-ink:#08262a;--line:#2d474c;--warn:#ff8a73;--amber:#f0c25a;--ok:#7fd69b}
[data-theme=contrast]{--blue:#ffe600;--bg:#000;--card:#000;--ink:#fff;--mute:#fff;--brand:#ffe600;--brand-ink:#000;--line:#fff;--warn:#ff7b7b;--amber:#ffe600;--ok:#7dff9b}
*{box-sizing:border-box}
html{font-size:var(--fs)}
body{margin:0;padding-top:env(safe-area-inset-top);-webkit-tap-highlight-color:transparent;background:var(--bg);color:var(--ink);font-family:"Atkinson Hyperlegible",system-ui,sans-serif;line-height:1.5;padding-bottom:7rem}
header{padding:1rem 1rem .5rem;display:flex;justify-content:space-between;align-items:center;gap:.5rem;flex-wrap:wrap;max-width:46rem;margin:auto}
h1{font-size:1.5rem;margin:0}h2{font-size:1.25rem;margin:0 0 .5rem}h3{font-size:1rem;margin:0}
main{max-width:46rem;margin:auto;padding:0 1rem}
button,select,input,textarea{font:inherit;color:inherit}
.card{background:var(--card);border:2px solid var(--line);border-radius:.9rem;padding:1rem;margin:.8rem 0}
.btn{background:var(--brand);color:var(--brand-ink);border:2px solid var(--brand);border-radius:.7rem;padding:.7rem 1.1rem;min-height:3rem;font-weight:700;cursor:pointer}
.btn.alt{background:transparent;color:var(--ink);border-color:var(--line)}
.btn.big{width:100%;font-size:1.15rem;min-height:3.6rem}
.btn.danger{background:var(--warn);border-color:var(--warn);color:#fff}
:focus-visible{outline:4px solid var(--amber);outline-offset:2px}
textarea,input,select{width:100%;background:var(--bg);border:2px solid var(--line);border-radius:.6rem;padding:.6rem;min-height:3rem;margin:.3rem 0}
label{font-weight:700}
.row{display:flex;gap:.6rem;align-items:center;flex-wrap:wrap}.row>*{flex:1}
.chips{display:flex;gap:.4rem;flex-wrap:wrap;margin:.4rem 0}
.chip{border:2px solid var(--line);background:transparent;border-radius:2rem;padding:.4rem .8rem;min-height:2.6rem;cursor:pointer}
.chip[aria-pressed=true]{background:var(--brand);color:var(--brand-ink);border-color:var(--brand)}
.pill{display:inline-block;padding:.1rem .6rem;border-radius:1rem;border:2px solid currentColor;font-size:.85rem;font-weight:700}
.ok{color:var(--ok)}.bad{color:var(--warn)}.mid{color:var(--amber)}.mute{color:var(--mute)}
.note{border-left:5px solid var(--line);padding:.2rem .8rem;margin:.6rem 0}
.note.dr{border-color:var(--brand);background:color-mix(in srgb,var(--brand) 10%,transparent)}
.pts{font-size:2.2rem;font-weight:700;color:var(--brand)}
#sos{position:fixed;right:1rem;bottom:calc(5.4rem + env(safe-area-inset-bottom));z-index:5;border-radius:3rem;padding:1rem 1.5rem;font-size:1.1rem;box-shadow:0 4px 14px #0005}
#toast{position:fixed;left:1rem;right:1rem;top:1rem;max-width:40rem;margin:auto;background:var(--ink);color:var(--bg);padding:1rem;border-radius:.8rem;z-index:9;display:none;font-weight:700}
dialog{border:3px solid var(--warn);border-radius:1rem;background:var(--card);color:var(--ink);max-width:30rem;width:92%}
.easy .hide-easy{display:none}
.flash{animation:fl .6s 3}@keyframes fl{50%{background:var(--warn);color:#fff}}
@media(prefers-reduced-motion:reduce){.flash{animation:none}}
.clin{outline:3px dashed var(--amber)}
body::before{content:"";position:fixed;top:0;right:0;width:60%;height:5rem;background:linear-gradient(120deg,#17a6a0,#0b7a78);opacity:.22;border-radius:0 0 0 100%;z-index:-1}
.logo{display:flex;align-items:center;gap:.4rem;font-weight:700;font-size:1.4rem;color:var(--blue)}.logo svg{width:2.1rem;height:2.1rem;color:var(--brand)}
.ib{background:none;border:0;color:var(--blue);min-width:3rem;min-height:3rem;cursor:pointer}.ib svg{width:1.7rem;height:1.7rem}
.hello{font-size:1.9rem;margin:.6rem 0 0;color:var(--blue)}.tag{margin:.1rem 0 1rem;font-size:1.05rem}
.status,.emerg,.tile{background:var(--card);border:2px solid var(--line);border-radius:1.1rem;box-shadow:0 3px 10px #1d4ea814;color:var(--ink);font:inherit;text-align:left;cursor:pointer}
.status{width:100%;display:flex;align-items:center;gap:.9rem;padding:.9rem 1rem;margin-bottom:.8rem}
.sc{width:2.8rem;height:2.8rem;border-radius:50%;background:var(--ok);color:#fff;display:grid;place-items:center;font-size:1.4rem;font-weight:700;flex:none}
.status.bad .sc{background:var(--warn)}.status.mid .sc{background:var(--amber)}
.chev{margin-left:auto;font-size:1.8rem;color:var(--blue)}.emerg .chev{color:var(--warn)}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:.8rem}
.tile{display:flex;flex-direction:column;align-items:center;justify-content:center;gap:.5rem;min-height:8.5rem;padding:1rem;text-align:center;font-weight:700;color:var(--blue)}.tile svg{width:3rem;height:3rem}
.emerg{width:100%;display:flex;align-items:center;gap:.9rem;padding:1rem;margin-top:.8rem;background:color-mix(in srgb,var(--brand) 14%,var(--card))}.emerg svg{width:2.6rem;height:2.6rem;color:var(--brand)}
.avatar{width:3.5rem;height:3.5rem;border-radius:50%;background:var(--brand);color:var(--brand-ink);display:grid;place-items:center;font-size:1.6rem;font-weight:700;flex:none}
#nav{position:fixed;left:0;right:0;bottom:0;z-index:6;display:flex;justify-content:space-around;background:var(--card);border-top:2px solid var(--line);padding:.3rem .2rem calc(.3rem + env(safe-area-inset-bottom))}
#nav button{background:none;border:0;color:var(--mute);display:flex;flex-direction:column;align-items:center;gap:.1rem;font-size:.75rem;min-width:3.6rem;min-height:3.4rem;cursor:pointer}
#nav button[aria-current=page]{color:var(--brand);font-weight:700}#nav svg{width:1.6rem;height:1.6rem}
.home #sos{display:none}
@font-face{font-family:"OpenDyslexic";src:local("OpenDyslexic"),url("fonts/OpenDyslexic-Regular.woff2") format("woff2")}
.dys,.dys button,.dys input,.dys select,.dys textarea{font-family:"OpenDyslexic","Lexend","Comic Sans MS",sans-serif!important}
.dys{letter-spacing:.04em;word-spacing:.12em;line-height:1.8}
.fsb{display:flex;gap:.5rem;align-items:flex-end}.fsb .chip{flex:1;min-height:3.4rem;font-weight:700}
#mbar{display:none;align-items:center;gap:.7rem;width:calc(100% - 2rem);max-width:44rem;margin:.2rem auto .4rem;padding:.7rem .9rem;background:var(--brand);color:var(--brand-ink);border:0;border-radius:1rem;font:inherit;text-align:left;cursor:pointer;box-shadow:0 3px 10px #0b7a7840}
#mbar svg{width:1.8rem;height:1.8rem;flex:none}#mbar>span:first-of-type{flex:1;min-width:0}#mbar small{display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}#mbar .chev{color:inherit;margin-left:0}
#vbar{display:none;align-items:center;gap:.5rem;width:calc(100% - 2rem);max-width:44rem;margin:.2rem auto .4rem;padding:.4rem .6rem .4rem .9rem;border:2px solid var(--brand);border-radius:1rem;background:var(--card)}
.ib.on{background:var(--brand);color:var(--brand-ink);border-radius:50%}
</style>
</head>
<body>
<div id="toast" role="alert"></div>
<header><div class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><rect x="6" y="2" width="12" height="20" rx="3"/><path d="M12 8v6M9 11h6"/></svg>Dr.Mobile</div>
<div style="display:flex"><button class="ib" id="listen" aria-label="Voice commands" aria-pressed="false"></button><button class="ib" id="bell" aria-label="Notifications"></button></div></header>
<button id="mbar" aria-live="polite"></button>
<div id="vbar" role="status"><span class="bad" aria-hidden="true">●</span><span id="vt">Listening. Say “commands” for the list.</span><button class="chip" id="voff" style="margin-left:auto">Stop</button></div>
<nav id="nav" aria-label="Main"></nav>
<main id="view" tabindex="-1"></main>
<button class="btn danger" id="sos">🆘 Get help</button>
<dialog id="dlg"><h2>Who should we contact?</h2><div id="dlgbody"></div><button class="btn alt big" onclick="dlg.close()">Close</button></dialog>

<script>
const $=s=>document.querySelector(s), dlg=$('#dlg');
const KEY='drmobile-v1';
const todayStr=()=>new Date().toISOString().slice(0,10);
const def={tab:'today',role:'patient',points:0,streak:0,lastCheckin:'',
 set:{fs:18,theme:'light',easy:false,vib:true,speak:false},
 meds:[{id:1,name:'Metformin',dose:'500 mg',time:'08:00',active:true,taken:{}},{id:2,name:'Lisinopril',dose:'10 mg',time:'13:00',active:true,taken:{}},{id:3,name:'Atorvastatin',dose:'20 mg',time:'20:00',active:true,taken:{}}],
 notes:[],readings:[],
 docs:[{name:'Dr Patel',role:'GP',phone:'020 7946 0001'},{name:'Nurse Okafor',role:'Diabetes nurse',phone:'020 7946 0002'}],
 contacts:[{name:'Sam (daughter)',phone:'07700 900123'},{name:'Carer line',phone:'020 7946 0999'}],
 appts:[{id:1,title:'Diabetes review',date:'2026-12-10',time:'10:30',who:'Dr Patel'}],
 msgs:[{from:'Dr Patel',text:'Hello – message us here about changes, injuries or appointments.',t:Date.now()}],
 chat:[],forum:[{who:'Joan',text:'Has anyone felt dizzy a few hours after Metformin? Mine settles with food.',re:['Yes, taking it with breakfast helped me. – Ravi']}],
 name:'Alex',msgSeen:0,reqs:[],share:{checkins:true,notes:true,readings:false},targets:{lo:4,hi:7}};
let S=Object.assign({},def,JSON.parse(localStorage.getItem(KEY)||'{}'));
const save=()=>{try{localStorage.setItem(KEY,JSON.stringify(S))}catch(e){}};
const esc=t=>String(t).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const isDr=()=>S.role==='clinician';

function toast(m,say=true){const t=$('#toast');t.textContent=m;t.style.display='block';clearTimeout(toast.h);toast.h=setTimeout(()=>t.style.display='none',5000);
  if(S.set.vib&&navigator.vibrate)navigator.vibrate([200,100,200]);if(say&&S.set.speak)speak(m);}
function speak(t){if(!('speechSynthesis' in window))return;speechSynthesis.cancel();speechSynthesis.speak(new SpeechSynthesisUtterance(t));}
function applySet(){document.documentElement.style.setProperty('--fs',S.set.fs+'px');document.body.dataset.theme=S.set.theme==='light'?'':S.set.theme;document.documentElement.dataset.theme=S.set.theme==='light'?'':S.set.theme;document.body.classList.toggle('easy',S.set.easy);document.body.classList.toggle('dys',!!S.set.dys);}

const TABS=[['today','Home'],['notes','My Health Diary'],['meds','Medication Manager'],['read','Health Monitoring'],['docs','My Doctors'],['ai','AI Assistant'],['forum','Community Forum'],['talk','Talk for me'],['cal','Calendar'],['msg','Messages'],['prof','Profile'],['set','Settings']];
const MAIN=['today','cal','msg','prof','set'];
const I=p=>`<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${p}</svg>`;
const ICON={home:I('<path d="M3 11l9-8 9 8"/><path d="M5 10v10h5v-6h4v6h5V10"/>'),cal:I('<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/>'),chat:I('<path d="M4 4h16v12H9l-5 4z"/>'),user:I('<circle cx="12" cy="8" r="4"/><path d="M4 21c0-4.5 3.5-7 8-7s8 2.5 8 7"/>'),gear:I('<circle cx="12" cy="12" r="3"/><path d="M12 2v3M12 19v3M2 12h3M19 12h3M5 5l2 2M17 17l2 2M19 5l-2 2M7 17l-2 2"/>'),
diary:I('<path d="M5 3h11l3 3v15H5z"/><path d="M9 9h6M9 13h6M9 17h3"/>'),pill:I('<rect x="2" y="8.5" width="20" height="7" rx="3.5" transform="rotate(-45 12 12)"/><path d="M9 9l6 6"/>'),steth:I('<path d="M5 3v6a4 4 0 008 0V3"/><path d="M9 13v1a5 5 0 0010 0v-3"/><circle cx="19" cy="9" r="2"/>'),chart:I('<path d="M5 21V12M12 21V4M19 21V9" stroke-width="4"/>'),
robot:I('<rect x="4" y="8" width="16" height="12" rx="4"/><path d="M12 8V5"/><circle cx="12" cy="4" r="1"/><circle cx="9" cy="14" r="1.2"/><circle cx="15" cy="14" r="1.2"/>'),group:I('<circle cx="12" cy="8" r="3"/><circle cx="5" cy="10" r="2"/><circle cx="19" cy="10" r="2"/><path d="M6 20c0-3.5 2.7-6 6-6s6 2.5 6 6"/>'),
heart:I('<path d="M12 21s-8-5-8-11a4.5 4.5 0 018-2.5A4.5 4.5 0 0120 10c0 6-8 11-8 11z"/><path d="M8 11h2l1.5-2 2 4 1-2h1.5"/>'),bell:I('<path d="M6 16v-5a6 6 0 0112 0v5l2 2H4z"/><path d="M10 21h4"/>'),mic:I('<rect x="9" y="3" width="6" height="12" rx="3"/><path d="M5 11a7 7 0 0014 0M12 18v3"/>')};
const BOT=[['today','Home','home'],['cal','Calendar','cal'],['msg','Messages','chat'],['prof','Profile','user'],['set','Settings','gear']];
function go(t){S.tab=t;save();render();}
function nav(){const cur=MAIN.includes(S.tab)?S.tab:'today';$('#nav').innerHTML=BOT.map(([k,l,i])=>`<button data-t="${k}" ${cur===k?'aria-current="page"':''}>${ICON[i]}${l}</button>`).join('');
  document.querySelectorAll('#nav button').forEach(b=>b.onclick=()=>go(b.dataset.t));}

/* ---------- Medicines helpers ---------- */
function medState(m){const d=todayStr();if(m.taken[d])return'taken';const [h,mi]=m.time.split(':');const due=new Date();due.setHours(+h,+mi,0,0);const diff=(Date.now()-due)/6e4;
  if(diff<0)return'upcoming';if(diff<=60)return'due';return'overdue';}
function checkOverdue(){S.meds.filter(m=>m.active).forEach(m=>{if(medState(m)==='overdue'&&!m.alerted?.[todayStr()]){m.alerted=m.alerted||{};m.alerted[todayStr()]=1;
  S.reqs.unshift({t:Date.now(),text:`Nurse alerted: ${m.name} not confirmed within 1 hour. Call-back requested.`});save();toast(`${m.name} is overdue. A nurse has been told and may call you. Please take it now.`);if(S.tab==='meds'||S.tab==='today')render();}});}

/* ---------- Readings ---------- */
const TYPES={glucose:{n:'Blood glucose',u:'mmol/L',f:v=>v<S.targets.lo?['Low – eat or drink 15 g fast sugar and recheck in 15 min. Call your nurse if it stays low.','bad']:v<=S.targets.hi?['Within your target range ('+S.targets.lo+'–'+S.targets.hi+').','ok']:v<=11?['A little high. Note what you ate and tell your nurse if this keeps happening.','mid']:['High. Drink water, check for symptoms, and contact your nurse or GP today.','bad']},
 bp:{n:'Blood pressure (top number)',u:'mmHg',f:v=>v<90?['Low. Sit down and tell your nurse if you feel faint.','bad']:v<=130?['In the usual range.','ok']:v<=160?['Raised. Recheck after resting 5 minutes.','mid']:['Very high. Contact your GP today. If you have chest pain or confusion, call 999.','bad']},
 hr:{n:'Heart rate',u:'bpm',f:v=>v<50?['Slow. Tell your nurse if you feel dizzy.','mid']:v<=100?['In the usual resting range.','ok']:['Fast. Rest and recheck in 10 minutes.','mid']}};

/* ---------- Views ---------- */
const FS=[['Small',16],['Medium',19],['Large',24]];
const nearFs=v=>FS.reduce((a,b)=>Math.abs(b[1]-v)<Math.abs(a[1]-v)?b:a)[1];
const V={
today(){const d=todayStr(),st=S.meds.filter(m=>m.active).map(medState),od=st.filter(x=>x==='overdue').length,du=st.filter(x=>x==='due').length;
 const [ic,h,sub,c]=od?['!','Medication missed',od+' overdue – a nurse has been told','bad']:du?['!','Time for your medicine','Tap to confirm','mid']:['✓','All caught up!','No missed medication','ok'];
 const T=[['notes','My Health Diary','diary'],['meds','Medication Manager','pill'],['docs','My Doctors','steth'],['read','Health Monitoring','chart'],['ai','AI Assistant','robot'],['forum','Community Forum','group']];
 return `<h2 class="hello">Hello, ${esc(S.name)}!</h2><p class="mute tag">Your health, all in one place. <b>⭐ ${S.points} points</b></p>
 <button class="status ${c}" data-go="meds"><span class="sc">${ic}</span><span><b>${h}</b><br><small>${sub}</small></span><span class="chev">›</span></button>
 <div class="grid">${T.map(([k,l,i])=>`<button class="tile" data-go="${k}">${ICON[i]}<span>${l}</span></button>`).join('')}</div>
 <button class="emerg" id="em">${ICON.heart}<span><b>Emergency Help</b><br><small>Tap for immediate support</small></span><span class="chev">›</span></button>
 <div class="row" style="margin-top:.8rem"><button class="btn alt" id="ci" ${S.lastCheckin===d?'disabled':''}>${S.lastCheckin===d?'✓ Checked in today':'I am okay today'}</button><button class="btn alt" data-go="talk">💬 Talk for me</button></div>`;},

notes(){const chips=['Tired','Dizzy','Pain','Thirsty','Nausea','Low mood','Confused','Slept badly'];
 return `<section class="card"><h2>${isDr()?'Patient notebook – clinician review':'My notebook'}</h2>
 <p class="mute hide-easy">Write what you did and how you feel. Your care team reads this every day. You can also use it to remember things.</p>
 <label for="nt">What happened today?</label><textarea id="nt" rows="4" placeholder="Today I…"></textarea>
 <div class="chips" role="group" aria-label="Symptoms">${chips.map(c=>`<button class="chip" aria-pressed="false">${c}</button>`).join('')}</div>
 <div class="row"><button class="btn" id="sn">Save note</button><button class="btn alt" id="dict">🎤 Speak it</button></div></section>
 ${S.notes.length?S.notes.map((n,i)=>`<article class="card"><b>${new Date(n.t).toLocaleString()}</b> ${n.sym.map(s=>`<span class="pill mid">${s}</span>`).join(' ')}
 <p>${esc(n.text)}</p>${n.reply?`<div class="note dr"><b>${esc(n.reply.by)}:</b> ${esc(n.reply.text)}</div>`:n.seen?'<p class="mute">Seen by your care team.</p>':'<p class="mute">Waiting for review</p>'}
 ${isDr()&&!n.reply?`<div class="clin"><input aria-label="Reply" id="r${i}" placeholder="Write a reply"><button class="btn" data-reply="${i}">Send reply</button></div>`:''}</article>`).join(''):'<p class="card">No notes yet. Your first note will appear here.</p>'}`;},

meds(){const d=todayStr(),lab={taken:['Taken ✓','ok'],upcoming:['Later today','mute'],due:['Take now','mid'],overdue:['Overdue – nurse told','bad']};
 return `<section class="card"><h2>Medicines</h2><p class="mute">Confirm each medicine to earn 10 points. If one is unconfirmed after 1 hour, a nurse is told and may call you.</p></section>
 ${S.meds.map(m=>{const st=medState(m),l=lab[st];return `<article class="card ${st==='overdue'?'flash':''}"><div class="row"><div><h3>${esc(m.name)} · ${esc(m.dose)}</h3><span class="pill ${l[1]}">${m.active?l[0]:'Stopped by doctor'}</span> <span class="mute">${m.time}</span></div>
 ${m.active&&st!=='taken'?`<button class="btn" data-take="${m.id}">I took it</button>`:''}</div>
 <div class="row" style="margin-top:.5rem"><button class="btn alt" data-ref="${m.id}">Order more</button>
 ${isDr()?`<div class="clin row"><input aria-label="New dose" id="d${m.id}" value="${esc(m.dose)}"><button class="btn" data-dose="${m.id}">Update dose</button><button class="btn alt" data-stop="${m.id}">${m.active?'Stop':'Restart'}</button></div>`:''}</div></article>`}).join('')}
 ${S.reqs.length?`<section class="card"><h3>Activity</h3>${S.reqs.slice(0,6).map(r=>`<div class="note">${new Date(r.t).toLocaleTimeString([], {hour:'2-digit',minute:'2-digit'})} – ${esc(r.text)}</div>`).join('')}</section>`:''}`;},

read(){const r=S.readings;return `<section class="card"><h2>Add a reading</h2>
 <label for="rt">What did you measure?</label><select id="rt">${Object.entries(TYPES).map(([k,v])=>`<option value="${k}">${v.n} (${v.u})</option>`).join('')}</select>
 <label for="rv">Number</label><input id="rv" type="number" step="0.1" inputmode="decimal"><button class="btn big" id="sr">Save and check</button>
 <h3>My glucose target (mmol/L)</h3><div class="row"><input id="tlo" type="number" step="0.1" value="${S.targets.lo}" aria-label="Lowest"><input id="thi" type="number" step="0.1" value="${S.targets.hi}" aria-label="Highest"></div><button class="btn alt" id="st">Save my target</button><p class="mute hide-easy">Your doctor can agree these with you. Device syncing (e.g. Bluetooth meters) is a later step.</p></section>
 ${r.slice(0,10).map(x=>`<div class="card"><b>${TYPES[x.k].n}: ${x.v} ${TYPES[x.k].u}</b> <span class="mute">${new Date(x.t).toLocaleString()}</span><p class="${x.c}">${esc(x.m)}</p></div>`).join('')||'<p class="card">No readings yet.</p>'}`;},

care(){return `<section class="card"><h2>My doctors and nurses</h2>${S.docs.map(d=>`<div class="row"><div><b>${esc(d.name)}</b><br><span class="mute">${esc(d.role)}</span></div><a class="btn alt" style="text-align:center;text-decoration:none" href="tel:${d.phone.replace(/\s/g,'')}">Call</a></div>`).join('<hr>')}
 <div class="row"><input id="dn" placeholder="Name"><input id="dr" placeholder="Role"><input id="dp" placeholder="Phone"></div><button class="btn alt" id="ad">Add to my team</button>
 <p class="mute hide-easy">Everyone on your team can see your history, so you only tell them once.</p></section>
 <section class="card"><h2>Appointments</h2>${S.appts.map(a=>`<p><b>${a.date} ${a.time}</b> – ${esc(a.title)} (${esc(a.who)})</p>`).join('')||'<p>None.</p>'}
 <div class="row"><input id="at" placeholder="What for?"><input id="ad2" type="date" aria-label="Date"><input id="atm" type="time" aria-label="Time"></div><button class="btn" id="aa">${isDr()?'Book appointment':'Ask for appointment'}</button></section>
 <section class="card"><h2>Messages</h2>${S.msgs.map(m=>`<div class="note ${m.from!=='You'?'dr':''}"><b>${esc(m.from)}</b>: ${esc(m.text)}</div>`).join('')}
 <input id="mt" placeholder="Report a change or injury"><button class="btn" id="sm">Send to whole team</button></section>
 <section class="card"><h2>Who can see my information</h2><p class="mute">You decide. Doctors, nurses and family only see what you switch on.</p>${[['checkins','Daily check-ins and appointments'],['notes','My notebook'],['readings','My readings']].map(([k,l])=>`<label class="row" style="font-weight:400"><input type="checkbox" data-share="${k}" ${S.share[k]?'checked':''} style="flex:0 0 2rem;min-height:2rem"><span>${l}</span></label>`).join('')}<p>Family: ${S.contacts.map(c=>esc(c.name)).join(', ')}</p></section>`;},

help(){return `<section class="card"><h2>Symptom helper</h2><p class="mute">Describe how you feel. This is a simple demo helper, not a diagnosis.</p>
 ${S.chat.map(c=>`<div class="note ${c.bot?'dr':''}"><b>${c.bot?'Helper':'You'}:</b> ${esc(c.text)}</div>`).join('')}
 <input id="ct" placeholder="e.g. I feel dizzy and thirsty"><button class="btn" id="sc">Ask</button></section>
 <section class="card"><h2>Services</h2><div class="row"><button class="btn alt" id="ph">📍 Find a pharmacy</button><button class="btn alt" id="kit">🧪 Request home test kit</button><button class="btn alt" id="ph2">📷 Photo check (coming soon)</button></div></section>
 <section class="card"><h2>Community</h2>${S.forum.map((p,i)=>`<article class="note"><b>${esc(p.who)}</b>: ${esc(p.text)}${p.re.map(r=>`<div class="mute">↳ ${esc(r)}</div>`).join('')}<input id="fr${i}" placeholder="Reply kindly"><button class="btn alt" data-fr="${i}">Reply</button></article>`).join('')}
 <input id="fp" placeholder="Ask others: has anyone felt…?"><button class="btn" id="fa">Post question</button>
 <p class="mute">Community members are not clinicians. Never share your address or full name.</p></section>`;},

talk(){const P=[['💧','I need a drink'],['🍽️','I am hungry'],['🚽','I need the toilet'],['😣','I am in pain'],['😴','I am tired'],['💊','I need my medicine'],['🆘','Please help me'],['👍','Yes'],['👎','No'],['🙂','I feel fine'],['📞','Please call my family'],['🔁','Please say that again']];
 return `<section class="card"><h2>Talk for me</h2><p class="mute">Tap a picture and Dr Mobile says it aloud. Or type your own words.</p>
 <div style="display:grid;grid-template-columns:repeat(auto-fill,minmax(7.5rem,1fr));gap:.6rem">${P.map(([e,t])=>`<button class="btn alt" data-say="${t}" style="display:flex;flex-direction:column;gap:.2rem;padding:.8rem"><span style="font-size:2.2rem">${e}</span><span>${t}</span></button>`).join('')}</div>
 <input id="sy" placeholder="Type something to say"><button class="btn big" id="sb">🔊 Say it</button></section>`;},
set(){const s=S.set;return `<section class="card"><h2>Make Dr Mobile fit you</h2>
 <label id="fsl">Text size</label><div class="fsb" role="group" aria-labelledby="fsl">${FS.map(([n,v])=>`<button class="chip" data-fs="${v}" aria-pressed="${nearFs(s.fs)===v}" style="font-size:${v}px">${n}</button>`).join('')}</div>
 <label for="th">Colours</label><select id="th">${[['light','Light'],['dark','Dark'],['contrast','High contrast']].map(([k,l])=>`<option value="${k}" ${s.theme===k?'selected':''}>${l}</option>`).join('')}</select>
 ${[['dys','Dyslexia-friendly font'],['easy','Easy-read mode (simpler words, less text)'],['vib','Vibration alerts'],['speak','Read alerts aloud (text-to-speech)']].map(([k,l])=>`<label class="row" style="font-weight:400"><input type="checkbox" data-k="${k}" ${s[k]?'checked':''} style="flex:0 0 2rem;min-height:2rem"><span>${l}</span></label>`).join('')}
 <button class="btn alt" id="tts">🔊 Test speech</button>
 <p class="mute">Voice commands: say “medicines”, “notebook”, “readings”, “care team”, “help”, “today” or “settings”.</p>
 <label for="role">Demo: view the app as</label><select id="role"><option value="patient">Patient</option><option value="clinician">Doctor / nurse (clinician view)</option></select>
 <button class="btn alt" id="dm">Demo: receive a message from my nurse</button>
 <button class="btn alt" id="rs">Reset all demo data</button></section>
 <section class="card" id="vcard"><h2>Voice control</h2><p class="mute">Turn it on, then say a command. It keeps listening until you say “stop listening”.</p>
 <button class="btn big" id="vc">${voiceOn?'Turn voice control off':'Turn voice control on'}</button>
 <h3 style="margin-top:1rem">Pages</h3><p>“Home” · “Diary” · “Medicines” · “Readings” · “Doctors” · “Assistant” · “Community” · “Talk” · “Calendar” · “Messages” · “Profile” · “Settings”</p>
 <h3>Actions</h3><p>“Back” · “Emergency” · “Check in” · “Read screen” · “Bigger text” · “Smaller text” · “Scroll down” · “Scroll up” · “Commands” · “Stop listening”</p>
 <p class="mute">You can say it naturally, for example “open medicines” or “go to calendar”.</p></section>`;}
};

const part=(f,...h)=>V[f]().split('<section').filter(x=>h.some(t=>x.includes('<h2>'+t))).map(x=>'<section'+x).join('');
V.docs=()=>part('care','My doctors','Messages');V.cal=()=>part('care','Appointments');V.msg=()=>part('care','Messages');
V.ai=()=>part('help','Symptom helper','Services');V.forum=()=>part('help','Community');
V.prof=()=>`<section class="card"><div class="row" style="flex-wrap:nowrap"><div class="avatar" style="flex:none">${esc((S.name||'A')[0])}</div><div><h2 style="margin:0">${esc(S.name)}</h2><span class="mute">Patient</span></div></div><label for="nm">My name</label><input id="nm" value="${esc(S.name)}"><button class="btn alt" id="sv">Save name</button></section>`+part('care','Who can see');
function render(){if(!V[S.tab])S.tab='today';nav();applySet();const t=S.tab,sub=!MAIN.includes(t);
 const lock=isDr()&&((t==='notes'&&!S.share.notes)||(t==='read'&&!S.share.readings));
 if(t==='msg'||t==='docs'){S.msgSeen=Math.max(0,...S.msgs.map(m=>m.t));save();}
 document.body.classList.toggle('home',t==='today');
 $('#view').innerHTML=(sub?`<button class="btn alt" id="bk">‹ Home</button><h2 style="margin:.8rem 0 0">${TABS.find(x=>x[0]===t)[1]}</h2>`:'')+(lock?'<section class="card"><h2>Not shared</h2><p>The patient has not given permission to share this with clinicians. They can switch it on in Profile.</p></section>':V[t]());bind();updateBar();window.scrollTo(0,0);}
function updateBar(){const b=$('#mbar'),n=S.msgs.filter(m=>m.from!=='You'&&m.t>(S.msgSeen||0));
 if(isDr()||!n.length){b.style.display='none';return;}
 const l=n[n.length-1];b.style.display='flex';b.innerHTML=ICON.chat+`<span><b>New message from ${esc(l.from)}</b><small>${esc(l.text)}</small></span>${n.length>1?`<span class="pill">+${n.length-1}</span>`:''}<span class="chev">›</span>`;}
if('serviceWorker' in navigator&&location.protocol.startsWith('http'))navigator.serviceWorker.register('sw.js').catch(()=>{});

function bind(){const on=(id,f)=>{const e=$('#'+id);if(e)e.onclick=f};
 document.querySelectorAll('[data-go]').forEach(b=>b.onclick=()=>go(b.dataset.go));on('bk',()=>go('today'));on('em',()=>$('#sos').click());
 on('dm',()=>{S.msgs.push({from:'Nurse Okafor',text:'Hi '+S.name+', how are your sugar levels today? Please add a reading when you can.',t:Date.now()});save();updateBar();toast('New message from Nurse Okafor');});
 on('vc',()=>{voiceOn?voiceStop():voiceStart();render();});
 on('sv',()=>{S.name=$('#nm').value.trim()||'Alex';save();toast('Name saved.');render();});
 const ro=$('#role');if(ro){ro.value=S.role;ro.onchange=e=>{S.role=e.target.value;save();render();};}
 on('ci',()=>{const d=todayStr(),y=new Date(Date.now()-864e5).toISOString().slice(0,10);S.streak=S.lastCheckin===y?S.streak+1:1;S.lastCheckin=d;S.points+=5;save();toast('Thank you. Your check-in is saved. +5 points');render();});
 /* notebook */
 document.querySelectorAll('.chip').forEach(c=>c.onclick=()=>c.setAttribute('aria-pressed',c.getAttribute('aria-pressed')!=='true'));
 on('sn',()=>{const t=$('#nt').value.trim();if(!t)return toast('Write a few words first.');
  S.notes.unshift({t:Date.now(),text:t,sym:[...document.querySelectorAll('.chip[aria-pressed=true]')].map(c=>c.textContent)});save();toast('Note saved. Your care team will review it.');render();});
 on('dict',()=>listen(txt=>{$('#nt').value+=' '+txt}));
 document.querySelectorAll('[data-reply]').forEach(b=>b.onclick=()=>{const i=b.dataset.reply,v=$('#r'+i).value.trim();if(!v)return;S.notes[i].reply={by:'Dr Patel',text:v};S.msgs.push({from:'Dr Patel',text:'I replied to your diary note: '+v,t:Date.now()});save();render();});
 /* meds */
 document.querySelectorAll('[data-take]').forEach(b=>b.onclick=()=>{const m=S.meds.find(x=>x.id==b.dataset.take);m.taken[todayStr()]=Date.now();S.points+=10;save();toast(`${m.name} confirmed. +10 points. Well done.`);render();});
 document.querySelectorAll('[data-ref]').forEach(b=>b.onclick=()=>{const m=S.meds.find(x=>x.id==b.dataset.ref);S.reqs.unshift({t:Date.now(),text:`Repeat prescription requested: ${m.name}. Awaiting doctor approval.`});save();toast('Request sent to your doctor.');render();});
 document.querySelectorAll('[data-dose]').forEach(b=>b.onclick=()=>{const m=S.meds.find(x=>x.id==b.dataset.dose);m.dose=$('#d'+m.id).value;S.reqs.unshift({t:Date.now(),text:`Doctor changed ${m.name} to ${m.dose}.`});save();render();});
 document.querySelectorAll('[data-stop]').forEach(b=>b.onclick=()=>{const m=S.meds.find(x=>x.id==b.dataset.stop);m.active=!m.active;S.reqs.unshift({t:Date.now(),text:`Doctor ${m.active?'restarted':'stopped'} ${m.name}.`});save();render();});
 /* readings */
 on('sr',()=>{const k=$('#rt').value,v=parseFloat($('#rv').value);if(isNaN(v))return toast('Type a number first.');const [m,c]=TYPES[k].f(v);
  S.readings.unshift({k,v,m,c,t:Date.now()});if(c==='bad')S.reqs.unshift({t:Date.now(),text:`Warning sent to care team: ${TYPES[k].n} ${v}.`});save();toast(m);render();});
 /* care */
 on('ad',()=>{const n=$('#dn').value.trim();if(!n)return;S.docs.push({name:n,role:$('#dr').value||'Clinician',phone:$('#dp').value||'—'});save();render();});
 on('aa',()=>{const t=$('#at').value.trim(),d=$('#ad2').value;if(!t||!d)return toast('Add what for and a date.');
  if(isDr())S.appts.push({id:Date.now(),title:t,date:d,time:$('#atm').value||'09:00',who:'Dr Patel'});else S.msgs.push({from:'You',text:`Please book: ${t} on ${d}`,t:Date.now()});save();render();});
 on('sm',()=>{const t=$('#mt').value.trim();if(!t)return;S.msgs.push({from:isDr()?'Dr Patel':'You',text:t,t:Date.now()});save();render();});
 /* help */
 on('sc',async()=>{const t=$('#ct').value.trim();if(!t)return;S.chat.push({text:t});save();render();let a;
  if(/chest pain|can.?t breathe|faint|stroke|slurred|face droop|unconscious/i.test(t))a=advise(t);
  else try{const res=await fetch('/api/chat',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({messages:S.chat.slice(-8).map(c=>({role:c.bot?'assistant':'user',content:c.text}))})});if(!res.ok)throw 0;a=(await res.json()).reply;}catch(e){a=advise(t);}
  S.chat.push({bot:1,text:a});save();render();});
 on('ph',()=>window.open('https://www.google.com/maps/search/pharmacy+near+me','_blank','noopener'));
 on('kit',()=>{S.reqs.unshift({t:Date.now(),text:'Home test kit requested.'});save();toast('Kit request sent. We will post it to you.');});
 on('ph2',()=>toast('Photo checking needs a clinical AI service. See the README.'));
 on('fa',()=>{const t=$('#fp').value.trim();if(!t)return;S.forum.unshift({who:'You',text:t,re:[]});save();render();});
 document.querySelectorAll('[data-fr]').forEach(b=>b.onclick=()=>{const v=$('#fr'+b.dataset.fr).value.trim();if(v){S.forum[b.dataset.fr].re.push(v+' – You');save();render();}});
 document.querySelectorAll('[data-say]').forEach(b=>b.onclick=()=>speak(b.dataset.say));
 on('sb',()=>{const v=$('#sy').value.trim();if(v)speak(v);});
 on('st',()=>{const lo=parseFloat($('#tlo').value),hi=parseFloat($('#thi').value);if(!(lo>0&&hi>lo))return toast('Lowest must be smaller than highest.');S.targets={lo,hi};save();toast('Target saved.');});
 document.querySelectorAll('[data-share]').forEach(c=>c.onchange=()=>{S.share[c.dataset.share]=c.checked;save();});
 /* settings */
 document.querySelectorAll('[data-fs]').forEach(b=>b.onclick=()=>{S.set.fs=+b.dataset.fs;save();render();});
 const th=$('#th');if(th)th.onchange=()=>{S.set.theme=th.value;save();applySet();};
 document.querySelectorAll('[data-k]').forEach(c=>c.onchange=()=>{S.set[c.dataset.k]=c.checked;save();applySet();});
 on('tts',()=>speak('Hello. This is how Dr Mobile will read to you.'));
 on('rs',()=>{if(confirm('Delete all saved data?')){localStorage.removeItem(KEY);location.reload();}});
}

/* Basic symptom helper – replace with a real AI API on a server */
function advise(t){t=t.toLowerCase();
 if(/chest pain|can.?t breathe|faint|stroke|slurred|face droop|unconscious/.test(t))return'This could be an emergency. Call 999 now. Press “Get help” to tell your family.';
 if(/dizz|shak|sweat|confus/.test(t))return'Dizziness, shaking or sweating can happen with low blood sugar. Check your glucose now. If under 4, take fast sugar. Tell your nurse in your notebook.';
 if(/thirst|urinat|toilet|blurr/.test(t))return'Thirst, passing more urine and blurred vision can mean high glucose. Check your level and tell your nurse today.';
 if(/swell|ankle|cough/.test(t))return'Swollen ankles or a new dry cough can be linked to some blood pressure medicines. Do not stop it yourself. Message your doctor.';
 return'Thank you. I have noted this. Add it to your notebook so your care team sees it. If it gets worse or you are worried, call your GP or NHS 111.';}

/* Emergency */
$('#sos').onclick=()=>{$('#dlgbody').innerHTML=`<p>Life-threatening? <a class="btn danger" style="display:block;text-align:center;text-decoration:none" href="tel:999">Call 999</a></p><hr>`+
 S.contacts.map(c=>`<p><a class="btn big" style="display:block;text-align:center;text-decoration:none" href="tel:${c.phone.replace(/\s/g,'')}">Call ${esc(c.name)}</a></p>`).join('')+'<button class="btn alt big" id="al">Send “I need help” message to family</button>';
 dlg.showModal();$('#al').onclick=()=>{S.reqs.unshift({t:Date.now(),text:'Help alert sent to family and carers.'});save();dlg.close();toast('Alert sent to your family and carers.');};};

/* Voice commands */
const SR=window.SpeechRecognition||window.webkitSpeechRecognition;
function listen(cb){if(!SR)return toast('Voice is not supported in this browser. Try Chrome or Edge.',false);const r=new SR();r.lang='en-GB';r.onresult=e=>cb(e.results[0][0].transcript.toLowerCase());r.onerror=()=>toast('I could not hear you. Try again.',false);r.start();}
let VOICE=null,voiceOn=false;
const vstat=m=>{const e=$('#vt');if(e)e.textContent=m;};
const stepFs=d=>{const i=FS.findIndex(x=>x[1]===nearFs(S.set.fs));S.set.fs=FS[Math.min(2,Math.max(0,i+d))][1];save();render();};
const ACTS=[
[/(stop|turn off|disable).*(listening|voice)|voice off/,()=>voiceStop(),'Voice control off'],
[/commands|what can i say|voice help/,()=>{go('set');const c=$('#vcard');if(c)c.scrollIntoView({behavior:'smooth'});},'Here are the voice commands'],
[/emergency|get help|call for help/,()=>$('#sos').click(),'Emergency help'],
[/read (this |the )?(screen|page)|read aloud|read out/,()=>speak($('#view').innerText),'Reading the screen'],
[/check ?in|i am okay|i'm okay/,()=>{go('today');const b=$('#ci');if(b&&!b.disabled)b.click();},'Checking in'],
[/(bigger|larger|increase).*text|text.*(bigger|larger)/,()=>stepFs(1),'Bigger text'],
[/(smaller|decrease).*text|text.*smaller/,()=>stepFs(-1),'Smaller text'],
[/scroll down/,()=>window.scrollBy({top:innerHeight*.7,behavior:'smooth'}),'Scrolling down'],
[/scroll up/,()=>window.scrollBy({top:-innerHeight*.7,behavior:'smooth'}),'Scrolling up'],
[/\bback\b/,()=>go('today'),'Back to home']];
const PAGES=[[/diary|notebook|notes/,'notes'],[/medic|pill|tablet/,'meds'],[/monitor|reading|glucose|sugar|blood/,'read'],[/doctor|nurse/,'docs'],[/assistant|symptom|\bai\b/,'ai'],[/community|forum/,'forum'],[/talk|speak for me|picture/,'talk'],[/calendar|appointment/,'cal'],[/message|inbox/,'msg'],[/profile|my account/,'prof'],[/setting|accessib/,'set'],[/\bhome\b|main menu|dashboard/,'today']];
function voiceCmd(t){t=t.toLowerCase().trim();vstat('Heard: “'+t+'”');
 for(const [re,fn,say] of ACTS)if(re.test(t)){fn();toast(say);return;}
 for(const [re,k] of PAGES)if(re.test(t)){go(k);toast('Opening '+TABS.find(x=>x[0]===k)[1]);return;}
 toast('Sorry, I did not understand “'+t+'”. Say “commands” for the list.');}
function voiceUI(){const b=$('#listen');b.setAttribute('aria-pressed',voiceOn);b.setAttribute('aria-label','Voice control '+(voiceOn?'on':'off'));b.classList.toggle('on',voiceOn);$('#vbar').style.display=voiceOn?'flex':'none';}
function voiceStart(){if(!SR)return toast('Voice control is not supported in this browser. Try Chrome or Edge.',false);
 voiceOn=true;VOICE=new SR();VOICE.lang='en-GB';VOICE.continuous=true;VOICE.interimResults=false;
 VOICE.onresult=e=>{for(let i=e.resultIndex;i<e.results.length;i++)if(e.results[i].isFinal)voiceCmd(e.results[i][0].transcript);};
 VOICE.onerror=e=>{if(e.error==='not-allowed'||e.error==='service-not-allowed'){voiceStop();toast('The microphone is blocked. Allow it in your browser settings.',false);}};
 VOICE.onend=()=>{if(voiceOn)try{VOICE.start();}catch(_){}};
 try{VOICE.start();}catch(_){}voiceUI();vstat('Listening. Say “commands” for the list.');toast('Voice control is on. Say “commands” to see what you can say.');}
function voiceStop(){voiceOn=false;try{VOICE&&VOICE.stop();}catch(_){}voiceUI();}
$('#listen').onclick=()=>{voiceOn?voiceStop():voiceStart();if(S.tab==='set')render();};$('#voff').onclick=()=>{voiceStop();if(S.tab==='set')render();};


$('#bell').innerHTML=ICON.bell;$('#listen').innerHTML=ICON.mic;$('#mbar').onclick=()=>go('msg');window.addEventListener('storage',e=>{if(e.key!==KEY||!e.newValue)return;const k={role:S.role,tab:S.tab},old=S.msgs.length;S=Object.assign({},def,JSON.parse(e.newValue),k);const n=S.msgs[S.msgs.length-1];if(S.msgs.length>old&&n.from!=='You'&&!isDr())toast('New message from '+n.from);updateBar();if(S.tab==='msg'||S.tab==='docs')render();});
$('#bell').onclick=()=>toast(S.reqs[0]?S.reqs[0].text:'No new notifications.');applySet();render();checkOverdue();setInterval(checkOverdue,6e4);
</script>
</body>
</html>
