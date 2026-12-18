from solo import name
import numpy as np
a=np.load('build/haruhikage/analysis/solo_keys.npy').astype(int)
r,g,b=a.transpose(3,0,1,2)
mask=((b-r>30)&(b>112)) | ((r-b>70)&(r>145))
def runs(t):
 for i,m in enumerate(mask[t]):
  u=np.diff(np.r_[0,m,0])
  for y,z in zip(np.flatnonzero(u>0),np.flatnonzero(u<0)):
   if z-y<9:continue
   col=a[t,i,(y+z)//2]
   yield (i+32,y,z,'R' if col[2]>col[0] else 'L')
if __name__=='__main__':
 for t in [1,2,3,6,17,25]:
  print(t)
  for m,y,z,h in runs(t):
   print(h,name(m),y,z,round((t-1.976)*97/30+(797-z)/87.2,2),round((z-y)/87.2,2))
