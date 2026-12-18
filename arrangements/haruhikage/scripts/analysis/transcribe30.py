from pathlib import Path
from struct import pack
from collections import defaultdict
# SMF type 1. 960 PPQN, 97 quarter notes/min, measured first downbeat near 1.48s.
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
tracks=[track([(0,0,meta(3,b'Haruhikage - 0 to 30s')),(0,1,meta(81,tempo.to_bytes(3,'big'))),(0,2,meta(88,bytes([6,3,36,8]))),(0,3,meta(89,bytes([5,0])))])]
parts=[('Piano - upper melody',0,0,103,70),('Lead vocal melody',1,73,103,64),('Piano - accompaniment',2,0,92,52),('Bass',3,33,83,64),('Drums',9,0,81,64)]
notes=[defaultdict(list) for _ in parts]
def tick(pos):return round(2240+480*pos)
def note(p,pos,key,dur,vel):
 start=tick(pos)
 if start<end:notes[p][key].append((start,min(tick(pos+dur),end),vel))
def chord(pos,keys,dur,vel):
 for j,k in enumerate(keys):note(2,pos+.012*j,k,dur-.012*j,vel-(j%3)*2)
# Intro lead, actual attacks picked from the spectral flux peaks.
for m,times in enumerate([[1.48,2.06,2.36,2.97],[3.29,3.76,3.92,4.23],[5.18,5.79,6.08,6.69],[7.01,7.48,7.64,7.93],[8.84,9.48,9.78,10.40],[10.70,11.18,11.33,11.64],[12.57,13.18,13.50,14.11],[14.43,14.90,15.06,15.37]]):
 for j,t in enumerate(times):
  pos=(t*960000000/tempo-2240)/480
  limit=(times[j+1]*960000000/tempo-2240)/480 if j<3 else (m+1)*6
  key=([87,85,83,85] if m%2==0 else [87,88,87,85])[j]
  note(0,pos,key,limit-pos-.035,[74,63,66,68][j]+m*2)
# Piano voicings and lower countermelody.
for m in range(8):
 b=6*m
 v=59+2*m
 if m==0:b+=.12
 if m%2==0:
  chord(b,[59,66,78,83],2.87,v)
  if m:chord(b+3,[59,66],2.94,v-6)
 else:
  chord(b,[52,59,64,80,83],2.85,v)
  if m==1:
   note(2,b+4,56,.95,66);note(2,b+5,58,.94,70)
  elif m==7:chord(b+3,[54,61,66,70,78],2.76,70)
  else:chord(b+3,[52,59,68],2.89,v-6)
for pos,k,d,v in [(13,61,4.8,75),(18,63,2.9,73),(21,64,2.88,76),(25,66,1.9,73),(27,73,2.9,68),(31,66,1.8,72),(33,66,2.93,72),(37,66,1.9,75),(39,61,2.95,73),(43,66,1.92,75)]:
 note(2,pos,k,d,v)
# Compound meter, vocal pickup and phrasing.
for pos,seq in [(47,[(59,.5),(61,.5)]),(48,[(63,1),(63,1),(61,1),(64,1),(63,1),(61,1)]),(54,[(61,1),(61,1),(59,1),(64,1),(63,1),(61,1)]),(60,[(61,2),(59,.5),(61,.5),(63,3)]),(69,[(63,1),(66,1),(71,1)]),(72,[(70,2),(71,1),(70,2),(71,1)]),(78,[(70,.5),(68,.5),(66,1)]),(81,[(66,1),(61,1),(64,1)]),(84,[(64,2),(63,1),(63,1)]),(89,[(54,1),(64,1),(63,1),(61,1)])]:
 for k,d in seq:
  note(1,pos,k,d*(.94 if d<1 else .965),85+(pos%3==0)*6-(d<1)*6)
  pos+=d
# Bass and keyboard chord changes in the sung section.
for j,(root,keys,arps) in enumerate([(47,[59,63,66,71],[66,63,66,63]),(40,[59,64,68,71],[68,64,68,64]),(47,[59,63,66,71],[66,63,66,63]),(47,[59,63,66,71],[66,63,66,71]),(40,[59,64,68,71],[68,71,68,71]),(42,[61,66,70,73],[70,73,70,66]),(47,[59,63,66,71],[66,71,66,63]),(47,[59,63,66,69],[66,69,66,69])]):
 b=48+6*j
 note(3,b,root,5.88,67)
 for h in [0,3]:
  chord(b+h,keys,2.87,59 if not h else 55)
  note(2,b+h+1,arps[0 if not h else 2],.94,62)
  note(2,b+h+2,arps[1 if not h else 3],.94,54)
for pos,key,d in [(24,47,5.85),(30,40,5.85),(36,47,1),(37,46,1),(38,44,1),(39,42,1),(40,39,2),(42,40,3),(45,42,2.87)]:
 note(3,pos,key,d,68 if pos<36 else 82)
for m in range(4,16):
 b=m*6
 for j in range(6):
  note(4,b+j,42,.22,[56,38,47,61,38,46][j])
 for j in ([0,2,5] if m<8 else [0,5]):note(4,b+j,36,.36,84 if j==0 else 70)
 note(4,b+3,38 if m<8 else 37,.36,88 if m<8 else 69)
 if m in [4,8]:note(4,b,49,2.5,62)
for p,k in [(44,38),(46,47),(46.5,45),(47,38),(47.5,43)]:note(4,p,k,.31,78)
for (name,ch,pg,vol,pan),groups in zip(parts,notes):
 events=[(0,0,meta(3,name.encode())),(0,1,bytes([192+ch,pg])),(0,2,bytes([176+ch,7,vol])),(0,2,bytes([176+ch,10,pan]))]
 for k,ns in groups.items():
  ns.sort()
  for (a,b,v),nxt in zip(ns,ns[1:]+[(end+1,0,0)]):
   b=min(b,nxt[0]-1)
   assert 0<=a<b<=end and 0<v<=127
   events.extend([(a,4,bytes([144+ch,k,int(v)])),(b,3,bytes([128+ch,k,0]))])
 tracks.append(track(events))
 print(name,sum(map(len,groups.values())))
out=Path('build/haruhikage/analysis/春日影_动画版_前30秒.mid')
out.write_bytes(chunk(b'MThd',pack('>HHH',1,len(tracks),960))+b''.join(tracks))
