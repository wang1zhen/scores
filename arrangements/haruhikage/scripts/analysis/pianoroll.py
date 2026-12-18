from pathlib import Path
import subprocess as sp, numpy as np
v=Path('arrangements/haruhikage/references/piano.mkv')
def keys():
 for m in range(32,96):
  oct,k=divmod(m-60,12)
  n=[0,.42,1,1.58,2,3,3.34,4,4.5,5,5.66,6][k]
  yield m,round(960+44*(7*oct+n))
if __name__=='__main__':
 cmd=['ffmpeg','-v','error','-i',v,'-an','-vf',r'select=not(mod(n\,60)),crop=1920:800:0:0','-frames:v','31','-fps_mode','passthrough','-f','rawvideo','-pix_fmt','rgb24','-']
 with sp.Popen(cmd,stdout=sp.PIPE) as p:
  data=[]
  for t in range(31):
   frame=np.frombuffer(p.stdout.read(1920*800*3),np.uint8).reshape(800,1920,3)
   data.append(np.stack([frame[:,x-3:x+4].mean(axis=1) for m,x in keys()]))
  p.stdout.read()
 np.save('build/haruhikage/analysis/solo_keys.npy',np.array(data).astype('uint8'))
