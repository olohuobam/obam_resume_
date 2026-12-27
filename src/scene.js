import {Scene,PerspectiveCamera,WebGLRenderer,BoxGeometry,MeshStandardMaterial,MeshBasicMaterial,Mesh,Group,TextureLoader,CanvasTexture,SRGBColorSpace,HemisphereLight,DirectionalLight,PlaneGeometry,ShadowMaterial,Raycaster,Vector2,PCFSoftShadowMap} from 'three';
const host=document.getElementById('crates');
const crates=[
 // bottom row first
 ['numoree','NUMOREÉ','United States'],['approvedin','ApprovedIn','Florida, US'],['butterfly-szn','Butterfly SZN','Dubai, UAE'],
 ['maharat-mechanical','Maharat Mechanical','Dubai, UAE'],['melody-medicine','Melody Medicine','Online'],['marvy','Marvy Global','Online'],
 ['beast','Beast','Online'],['maharat','Maharat','Arab world'],['life-on-lifes-terms','Life on Life’s Terms','Georgia, US']];
const W=1.78,H=1,D=1.05;
function label(name,to){
  const c=document.createElement('canvas');c.width=512;c.height=512;const g=c.getContext('2d');
  g.fillStyle='#ffc61a';g.fillRect(0,0,512,512);
  g.fillStyle='#e8ae00';g.fillRect(0,236,512,40);
  g.fillStyle='#fff';g.fillRect(44,64,424,384);
  g.fillStyle='#062b1c';let s=66;do{g.font=`800 ${s}px Archivo, sans-serif`;s-=2}while(g.measureText(name).width>376);
  g.fillText(name,68,150);g.fillRect(68,180,376,5);
  g.font='500 32px Archivo, sans-serif';g.fillText('From',68,240);g.fillText('To',68,345);
  g.font='700 42px Archivo, sans-serif';g.fillText('Akure, Nigeria',68,286);g.fillText(to,68,392);
  const t=new CanvasTexture(c);t.colorSpace=SRGBColorSpace;t.anisotropy=8;return t;
}
async function start(){
  await Promise.all([document.fonts.load('800 60px Archivo'),document.fonts.load('500 30px Archivo')]);
  const r=new WebGLRenderer({antialias:true,alpha:true});
  r.setPixelRatio(Math.min(devicePixelRatio,2));r.shadowMap.enabled=true;r.shadowMap.type=PCFSoftShadowMap;
  const scene=new Scene(),cam=new PerspectiveCamera(28,1,.1,60),stack=new Group();scene.add(stack);
  scene.add(new HemisphereLight(0xffffff,0x7fae96,3));
  const sun=new DirectionalLight(0xffffff,2.2);sun.position.set(-3.5,8,-1.5);sun.castShadow=true;sun.shadow.mapSize.set(2048,2048);
  Object.assign(sun.shadow.camera,{left:-8,right:8,top:8,bottom:-8});sun.shadow.radius=5;sun.shadow.bias=-.0005;scene.add(sun);
  const floor=new Mesh(new PlaneGeometry(40,40),new ShadowMaterial({color:0x00291a,opacity:.42}));floor.rotation.x=-Math.PI/2;floor.receiveShadow=true;scene.add(floor);
  const tl=new TextureLoader(),geo=new BoxGeometry(W,H,D),box=new MeshStandardMaterial({color:0xffc61a,roughness:.85});
  const jitter=[[0,.02,.03],[.04,-.12,-.05],[0,.1,.04],[-.1,.12,.06],[.05,-.05,-.04],[.12,.06,-.07],[.1,-.08,.09],[-.04,.1,-.05],[.02,-.14,.12]];
  const meshes=await Promise.all(crates.map(async([id,name,to],i)=>{
    const t=await tl.loadAsync(`shots/${id}.jpg`);t.colorSpace=SRGBColorSpace;t.anisotropy=r.capabilities.getMaxAnisotropy();
    const side=new MeshStandardMaterial({map:label(name,to),roughness:.85});
    const m=new Mesh(geo,[side,side,box,box,new MeshBasicMaterial({map:t}),side]);
    const [dx,dz,ry]=jitter[i],row=Math.floor(i/3),col=i%3-1;
    m.position.set(col*(W+.1)+dx,row*(H+.004)+H/2,dz);m.rotation.y=ry;m.castShadow=m.receiveShadow=true;
    m.userData={id,y:m.position.y,row,col};stack.add(m);return m;}));
  host.append(r.domElement);host.classList.add('ready');
  let yaw=-.78,pitch=.2,queued=false;
  const draw=()=>{queued=false;const a=host.clientWidth/host.clientHeight,d=Math.max(11,13.4/a);
    cam.position.set(Math.sin(yaw)*-d*Math.cos(pitch),1.45+Math.sin(pitch)*d,Math.cos(yaw)*d*Math.cos(pitch));cam.lookAt(0,1.25,0);r.render(scene,cam);};
  const ask=()=>{if(!queued){queued=true;requestAnimationFrame(draw);}};
  const size=()=>{r.setSize(host.clientWidth,host.clientHeight);cam.aspect=host.clientWidth/host.clientHeight;cam.updateProjectionMatrix();draw();};
  new ResizeObserver(size).observe(host);
  if(!matchMedia('(prefers-reduced-motion: reduce)').matches){
    const t0=performance.now();
    const drop=now=>{let busy=false;meshes.forEach((m,i)=>{const k=Math.min(1,Math.max(0,(now-t0-i*95)/520));if(k<1)busy=true;m.visible=k>0;m.position.y=m.userData.y+(1-k*k)*5;});draw();if(busy)requestAnimationFrame(drop);};
    requestAnimationFrame(drop);
  }
  const ray=new Raycaster(),p=new Vector2();
  const hit=e=>{const b=r.domElement.getBoundingClientRect();p.set((e.clientX-b.left)/b.width*2-1,1-(e.clientY-b.top)/b.height*2);ray.setFromCamera(p,cam);return ray.intersectObjects(meshes)[0]?.object;};
  let down=null,moved=0;
  host.addEventListener('pointerdown',e=>{down=[e.clientX,e.clientY];moved=0;host.setPointerCapture(e.pointerId);});
  host.addEventListener('pointermove',e=>{if(!down){host.style.cursor=hit(e)?'pointer':'grab';return;}
    const dx=e.clientX-down[0],dy=e.clientY-down[1];moved+=Math.abs(dx)+Math.abs(dy);down=[e.clientX,e.clientY];yaw-=dx*.007;pitch=Math.min(.75,Math.max(.04,pitch+dy*.004));host.style.cursor='grabbing';ask();});
  host.addEventListener('pointerup',e=>{if(down&&moved<6){const m=hit(e);if(m)document.getElementById(m.userData.id)?.scrollIntoView({behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth',block:'center'});}down=null;});
  host.addEventListener('pointercancel',()=>down=null);
}
start().catch(()=>host.classList.add('flat'));
