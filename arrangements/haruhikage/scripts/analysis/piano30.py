from rollnotes import *
from collections import defaultdict
from solo import x
hits=defaultdict(list)
for t in range(1,30):
 v=[(round((t-1.976)*97/30+(797-z)/87.2+.73,3),m,y,z,h) for m,y,z,h in runs(t) if z<740]
 phase=np.median([q-round(q*2)/2 for q,m,y,z,h in v if y>13])
 for q,m,y,z,h in v:
  c=a[t,m-32,(y+z)//2]
  white=m%12 in [0,2,4,5,7,9,11]
  if h=='L' and (c[0]<185 or (c[1]>148)!=white): continue
  if h=='R' and ((c[0]>110)!=white or c[2]<120):continue
  time=round((q-phase)*6)/6
  dur=round((z-y+1.6)/87.2*6)/6
  hits[time,h,m].append([dur,t,y,z])
from pathlib import Path
from struct import pack
from collections import defaultdict
# SMF type 1. 960 PPQN, 97 quarter notes/min, measured first downbeat near 1.98s.
tempo=618557
end=46560
def vlq(x):
 v=[x&127]
 while x>127:
  x>>=7
  v.insert(0,(x&127)|128)
 return bytes(v)
def meta(n,d):
 return bytes([255,n])+vlq(len(d))+d
def chunk(tag,data):return tag+pack('>I',len(data))+data
def track(events):
 t=0
 d=b''
 for at,pri,event in sorted(events):
  assert 0<=at<=end
  d+=vlq(at-t)+event
  t=at
 return chunk(b'MTrk',d+vlq(end-t)+meta(47,b''))
# The first two bass notes extend beyond the top of a single video frame.
# White-key blocks for E can overlap the D# detection window.
nts=[]
for (q,h,m),d in sorted(hits.items()):
 if q>90 or (h=='L' and m%12==3 and (q,h,m+1) in hits):continue
 dur=max(row[0] for row in d)
 if m==47 and q in (12,24):dur=12
 if q==84 and m==54:dur=3
 if q==87 and m==54:dur=1
 if q in [53,59,86] and h=='R':dur=1
 assert dur>=1/3
 # Estimate dynamics from note shading, with a softer pulse on inner notes.
 rgb=np.median([a[t,m-32,(y+z)//2] for du,t,y,z in d],axis=0)
 black=m%12 in (1,3,6,8,10)
 if h=='R':
  v=round(77+(rgb[2]-(161 if black else 191))*.46)
  if m==66 and q<45:v-=9
  v=max(54,min(95,v))
 else:
  v=round(61+(rgb[1]-(129 if black else 169))*.48)
  if m<49:v-=2
  v=max(47,min(76,v))
 nts.append((q,h,m,dur,v))
print(len(nts),'notes')
for q,h,m,dur,v in nts:
 assert not any(q<t<q+dur-.001 and n==m for t,_,n,_,_ in nts),(q,h,m,dur)
def pos(q):return min(end,round(3069+q*480))
for shift,label in enumerate(('原调','升半音')):
 tracks=[track([(0,0,meta(3,b'Haruhikage - piano solo')),(0,1,meta(81,tempo.to_bytes(3,'big'))),(0,2,meta(88,bytes([6,3,36,8]))),(0,3,meta(89,bytes([0 if shift else 5,0])))])]
 for ch,hand in enumerate('RL'):
  ev=[(0,0,meta(3,b'Piano - right hand' if not ch else b'Piano - left hand')),(0,1,bytes([192+ch,0])),(0,2,bytes([176+ch,10,69 if not ch else 58]))]
  for q,h,m,dur,v in nts:
   if h!=hand:continue
   start=pos(q);stop=min(end,pos(q+dur)-min(24,round(16*dur))) if pos(q+dur)<end else end
   assert start<stop
   ev.extend([(start,4,bytes([144+ch,m+shift,v])),(stop,3,bytes([128+ch,m+shift,0]))])
  # Refresh sustain pedal at each compound beat.
  for q in range(0,91,3):
   ev.extend([(pos(q)+32,2,bytes([176+ch,64,100])),(min(end,pos(q+3)-15),1,bytes([176+ch,64,0]))])
  tracks.append(track(ev))
 out=Path('build/haruhikage/analysis/春日影_钢琴独奏_前30秒_'+label+'.mid')
 out.write_bytes(chunk(b'MThd',pack('>HHH',1,len(tracks),960))+b''.join(tracks))
