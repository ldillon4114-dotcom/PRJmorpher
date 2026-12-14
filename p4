
/* ---------- canvas fx ---------- */
var cv=$('#cv'),ctx=cv.getContext('2d'),raf=0,fx=0,fxt=0,fxc='#fff',particles=[],stageTapOnce=null;
function sizeCv(){var r=cv.getBoundingClientRect();cv.width=r.width*2;cv.height=r.height*2}
window.addEventListener('resize',function(){sizeCv();drawDevice(cur?cur.ty:'buckle',cur?cur.c:'#f5c542')});
function loop(){
 if(!fx&&!particles.length&&!gemOn){raf=requestAnimationFrame(loop);return}
 var w=cv.width,h=cv.height;
 ctx.clearRect(0,0,w,h);
 drawDevice(cur?cur.ty:'buckle',cur?cur.c:'#f5c542');
 if(fx){
  fxt++;
  ctx.save();
  ctx.globalAlpha=Math.max(0,1-fxt/fxDur);
  if(fxKind==='flash'){ctx.fillStyle=fxc;ctx.fillRect(0,0,w,h)}
  if(fxKind==='rings'){ctx.strokeStyle=fxc;ctx.lineWidth=6;
   for(var i=0;i<3;i++){var rr=(fxt*14+i*w*0.18)%(w*0.9);ctx.globalAlpha=Math.max(0,1-fxt/fxDur)*(1-rr/(w*0.9));ctx.beginPath();ctx.arc(w/2,h*0.42,rr,0,7);ctx.stroke()}}
  if(fxKind==='rays'){ctx.fillStyle=fxc;var a;
   for(i=0;i<12;i++){a=fxt*0.05+i*Math.PI/6;ctx.globalAlpha=Math.max(0,1-fxt/fxDur)*0.5;ctx.beginPath();ctx.moveTo(w/2,h*0.42);ctx.lineTo(w/2+Math.cos(a)*w,h*0.42+Math.sin(a)*w);ctx.lineTo(w/2+Math.cos(a+0.12)*w,h*0.42+Math.sin(a+0.12)*w);ctx.fill()}}
  ctx.restore();
  if(fxt>fxDur)fx=0;
 }
 particles=particles.filter(function(p){return p.a>0.02});
 particles.forEach(function(p){p.x+=p.vx;p.y+=p.vy;p.a*=0.97;ctx.globalAlpha=p.a;ctx.fillStyle=p.c;ctx.beginPath();ctx.arc(p.x,p.y,p.r,0,7);ctx.fill();ctx.globalAlpha=1});
 if(gemOn){drawGemFrame()}
 if(fxRun){fxRun()}
 raf=requestAnimationFrame(loop);
}
function stopFX(){fx=0;fxRun=null;particles=[];gemOn=false;$('#flash').style.opacity=0;$('#mcall').style.opacity=0;$('#mc').style.opacity=0}
var fxKind='',fxDur=60,fxRun=null;
function boom(n,kind,col,dur){
 var w=cv.width,h=cv.height;
 for(var i=0;i<n;i++)particles.push({x:w/2,y:h*0.42,vx:(Math.random()-0.5)*18,vy:(Math.random()-0.7)*18,r:Math.random()*5+2,a:1,c:col||'#fff'});
 fx=1;fxt=0;fxKind=kind||'rings';fxDur=dur||60;fxc=col||'#fff';
}
/* device drawing */
function drawDevice(ty,c){
 var w=cv.width,h=cv.height,s=w/420;
 ctx.save();ctx.translate(w/2,h*0.44);ctx.scale(s,s);
 ctx.shadowColor=c;ctx.shadowBlur=30;
 ctx.fillStyle='#0e0e16';ctx.strokeStyle=c;ctx.lineWidth=6;
 if(ty==='buckle'){
  ctx.beginPath();ctx.arc(0,0,95,0,7);ctx.fill();ctx.stroke();
  ctx.beginPath();ctx.arc(0,0,62,0,7);ctx.fillStyle=c;ctx.fill();
  ctx.fillStyle='#0e0e16';ctx.font='bold 46px sans-serif';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillText('⚡',0,4);
  ctx.fillStyle=c;ctx.beginPath();ctx.arc(-95,0,14,0,7);ctx.fill();ctx.beginPath();ctx.arc(95,0,14,0,7);ctx.fill();
 }else if(ty==='wrist'){
  ctx.fillStyle='#14141f';ctx.fillRect(-140,-16,280,52);ctx.strokeRect(-140,-16,280,52);
  ctx.beginPath();ctx.arc(0,0,78,0,7);ctx.fillStyle='#0e0e16';ctx.fill();ctx.stroke();
  ctx.beginPath();ctx.arc(0,0,48,0,7);ctx.fillStyle=c;ctx.fill();
  ctx.fillStyle='rgba(255,255,255,.85)';ctx.beginPath();ctx.arc(-16,-16,12,0,7);ctx.fill();
 }else if(ty==='phone'){
  ctx.fillStyle='#0e0e16';ctx.fillRect(-60,-100,120,200);ctx.strokeRect(-60,-100,120,200);
  ctx.fillStyle=c;ctx.fillRect(-44,-84,88,70);
  ctx.fillStyle='#0e0e16';ctx.fillRect(-44,-2,88,84);
  ctx.fillStyle=c;for(var i=0;i<3;i++){ctx.beginPath();ctx.arc(-28+i*28,32,12,0,7);ctx.fill()}
 }else if(ty==='charger'){
  ctx.fillStyle='#0e0e16';ctx.fillRect(-50,-100,100,180);ctx.strokeRect(-50,-100,100,180);
  ctx.fillStyle=c;ctx.beginPath();ctx.arc(0,-40,38,0,7);ctx.fill();
  ctx.fillStyle='#0e0e16';ctx.fillRect(-50,-14,100,18);
  ctx.fillStyle=c;ctx.fillRect(-30,20,60,34);
 }else if(ty==='star'){
  ctx.fillStyle=c;ctx.beginPath();
  for(var i2=0;i2<10;i2++){var a2=-Math.PI/2+i2*Math.PI/5,r2=i2%2?42:95;ctx.lineTo(Math.cos(a2)*r2,Math.sin(a2)*r2)}
  ctx.closePath();ctx.fill();ctx.stroke();
  ctx.fillStyle='#0e0e16';ctx.beginPath();ctx.arc(0,0,44,0,7);ctx.fill();
  ctx.fillStyle=c;ctx.font='bold 40px sans-serif';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillText('★',0,2);
 }else if(ty==='blade'){
  ctx.fillStyle=c;ctx.fillRect(-16,-130,32,180);
  ctx.fillStyle='#0e0e16';ctx.fillRect(-40,50,80,56);ctx.strokeRect(-40,50,80,56);
  ctx.fillStyle=c;ctx.fillRect(-10,106,20,34);
 }else{ctx.beginPath();ctx.arc(0,0,80,0,7);ctx.fill();ctx.stroke()}
 ctx.restore();
}
/* gem */
var gemGlow=0.35,gemOn=false,charging=false,gemKind='crystal',gemCol='#f5c542',gemSound=null;
function drawGem(k,g0){
 gemKind=k;gemGlow=g0||0.35;gemOn=true;
 gemCol=cur&&cur.g?cur.c:'#f5c542';
 gemSound=setInterval(function(){if(charging&&Math.random()<0.3)S('gem_charge',0.12+gemGlow*0.5)},700);
}
function gemFrame(){
 var w=cv.width,h=cv.height,cx2=w/2,cy2=h*0.42;
 ctx.save();ctx.shadowColor=gemCol;ctx.shadowBlur=40+gemGlow*80;
 ctx.fillStyle=gemCol;
 if(gemKind==='coin'){ctx.beginPath();ctx.arc(cx2,cy2,70+gemGlow*14,0,7);ctx.fill();ctx.fillStyle='#0e0e16';ctx.font='bold 52px sans-serif';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillText('⚡',cx2,cy2+4)}
 else if(gemKind==='star'){ctx.beginPath();for(var i=0;i<10;i++){var a=-Math.PI/2+i*Math.PI/5,r=i%2?34:86;ctx.lineTo(cx2+Math.cos(a)*r,cy2+Math.sin(a)*r)}ctx.closePath();ctx.fill()}
 else if(gemKind==='key'){ctx.fillRect(cx2-16,cy2-80,32,110);ctx.beginPath();ctx.arc(cx2,cy2+40,30,0,7);ctx.fill()}
 else{ctx.beginPath();ctx.moveTo(cx2,cy2-84);ctx.lineTo(cx2+66,cy2-20);ctx.lineTo(cx2+40,cy2+74);ctx.lineTo(cx2-40,cy2+74);ctx.lineTo(cx2-66,cy2-20);ctx.closePath();ctx.fill()}
 ctx.restore();
 if(charging&&Math.random()<0.6){particles.push({x:cx2+(Math.random()-0.5)*120,y:cy2+(Math.random()-0.5)*120,vx:0,vy:-3,r:Math.random()*3+1,a:1,c:'#fff'})}
 if(!charging&&gemGlow>0.35)gemGlow*=0.985;
}
function gemFrameWrap(){}
function gemCharge(on){
 charging=on;
 if(on){S('gem_charge',0.4);gemGlow=0.35}
 else{if(gemGlow>=1)boom(26,'rays',gemCol,50);S('gem_glow',0.6)}
}
/* ---------- interactions ---------- */
function S(n,v){if(window.playsfx)playsfx(n,v===undefined?0.8:v)}
function flashCol(col,ms){var f=$('#flash');f.style.background=col;f.style.transition='none';f.style.opacity=0.95;setTimeout(function(){f.style.transition='opacity .5s';f.style.opacity=0},ms||120)}
function showCall(t,c){var m=$('#mcall');m.textContent=t;m.style.color=c;var mc=$('#mc');mc.textContent=t;mc.style.color=c;m.style.transition='none';m.style.opacity=1;setTimeout(function(){m.style.transition='opacity .8s';m.style.opacity=0},1100)}
function morphFX(){
 sizeCv();var c=cur.c;
 var era1=['mmpr','alien','zeo','turbo','space'].indexOf(cur.id)>=0;
 S(era1?'morph1':'morph2',1);
 showCall(cur.mc,c);
 flashCol(c,140);boom(30,'rays',c,70);
 var step=0;
 fxRun=function(){
  if(step<cur.r.length&&fxt%14===0){
   showCall(cur.r[step]==='#1c1c1c'?'BLACK RANGER':colName(cur.r[step]),cur.r[step]);
   boom(8,'flash',cur.r[step],18);
   step++;
  }
 };
 setTimeout(function(){fxRun=null;showCall(cur.mc+' — ROLL CALL COMPLETE',c)},cur.r.length*14*16+600);
}
function colName(hex){
 var map={'#e0362e':'RED RANGER','#2b6ad4':'BLUE RANGER','#1c1c1c':'BLACK RANGER','#f5d21b':'YELLOW RANGER','#f26fb2':'PINK RANGER','#1e8a3c':'GREEN RANGER','#f5f5f5':'WHITE RANGER','#c9a227':'GOLD RANGER','#c0c0c0':'SILVER RANGER','#7fd4e8':'BLUE ALIEN','#4aa5c0':'BLUE ALIEN','#e8e8f5':'ALIEN RANGER','#b57fd4':'PINK ALIEN','#1c9ad6':'CYAN RANGER','#9a2bd6':'PURPLE RANGER','#a9a9a9':'TITANIUM RANGER','#e8e8e8':'RANGER','#f9a13a':'ORANGE RANGER'};
 return map[hex]||'RANGER';
}
function battFX(){
 sizeCv();S('battlizer',1);showCall(cur.b.call,'#e0362e');
 boom(40,'rings','#f5c542',80);
 var f=$('#flash');f.style.background='#f5c542';f.style.transition='none';f.style.opacity=0.9;
 setTimeout(function(){f.style.transition='opacity .6s';f.style.opacity=0},200);
 setTimeout(function(){S('sword',0.7)},900);
}
function itemFX(kind,name){
 sizeCv();
 if(kind==='weapons'){
  var isW=/blaster|cannon|gun|launcher|zooka|bow|fin|claw|glove/i.test(name);
  if(isW){S('blaster',1);boom(16,'flash','#ffd76e',24);showCall('💥 '+name+'!','#ffd76e')}
  else{S('sword',1);boom(10,'flash','#fff',20);showCall('⚔ '+name+'!','#fff')}
 }else{S('roar',1);boom(20,'rays',cur.c,60);showCall(name.toUpperCase()+'!',cur.c)}
}
function megaFX(){
 sizeCv();S('assemble',1);showCall('MEGAZORD ASSEMBLED!','#f5c542');
 boom(36,'rings','#f5c542',90);
 var f=$('#flash');f.style.background='#fff';f.style.transition='none';f.style.opacity=0.85;
 setTimeout(function(){f.style.transition='opacity .7s';f.style.opacity=0},260);
 setTimeout(function(){S('roar',0.8)},1100);
}
function scrollFX(){
 sizeCv();S('scroll',1);
 showCall(cur.s.n.toUpperCase(),'#f5c542');
 boom(14,'rings','#f5c542',50);
 var mc=$('#mc');mc.textContent=cur.s.txt;mc.style.color='#f5c542';mc.style.transition='opacity 1s';mc.style.opacity=1;
 setTimeout(function(){mc.style.opacity=0},3200);
}
function drawGemFrame(){gemFrame()}
$('#cv').addEventListener('click',function(){if(curTab==='scroll'&&stageTapOnce)stageTapOnce()});
sizeCv();loop();
