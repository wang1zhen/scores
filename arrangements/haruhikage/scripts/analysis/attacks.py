from freq import *
def stft(x):
 s=np.lib.stride_tricks.sliding_window_view(np.pad(x,(960,960)),1920)[::160]
 return abs(np.fft.rfft(s*np.hanning(1920),4096))[:,:1300]
a=stft(x); b=stft(np.fromfile('build/haruhikage/analysis/side.raw','<f4'))
c=a+b*1.8
delta=np.maximum(c[5:]**.45-c[:-5]**.45,0)
z=delta[:,80:].sum(axis=1)
for i in range(144,len(z)-7):
 if z[i]<max(z[i-7:i+8]) or z[i]<10:continue
 d=c[i+5]-c[i]
 ii=np.where((d[1:-1]>d[0:-2])&(d[1:-1]>d[2:]))[0]+1
 ii=[k for k in ii if k>15 and d[k]>.06]
 print('%.2f %3d'%((i+2)/100,z[i]),' '.join('%s:%d'%(name(int(round(69+12*np.log2(k*16000/4096/442)))),k*16000/4096) for k in sorted(ii,key=lambda k:-d[k])[:7]))
