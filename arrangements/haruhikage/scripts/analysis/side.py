import numpy as np
x=np.fromfile("build/haruhikage/analysis/side.raw",'<f4')
def name(m):
 return 'C C# D Eb E F F# G Ab A Bb B'.split()[m%12]+str(m//12-1)
def peaks(t,win=.2):
 s=x[round(t*16000):round((t+win)*16000)]
 a=abs(np.fft.rfft(s*np.hanning(len(s)),32000))
 ii=np.where((a[1:-1]>a[:-2])&(a[1:-1]>a[2:]))[0]+1
 ii=ii[(ii>85)&(ii<2400)]
 return [(round(69+12*np.log2(i/880)),round(i/2,1),round(20*np.log10(a[i]*4/len(s)))) for i in sorted(ii,key=lambda i:-a[i])[:14]]
if __name__=='__main__':
 for t in np.arange(0,30,.25):
  p=peaks(t,.24)
  if not p or p[0][2]<-70: continue
  print('%5.2f'%t,p[0][2],' '.join(name(m) for m,f,v in p[:8] if v>=p[0][2]-19))
