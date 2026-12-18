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
for (q,h,m),d in sorted(hits.items()):
 if q>91:continue
 print('%5.2f %s %s %5.2f'%(q,h,name(m),max(r[0] for r in d)), ' '.join('%d:%s'%(t,round(du,2)) for du,t,y,z in d))
