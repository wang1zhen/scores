from pathlib import Path
import csv, secrets, subprocess as sp
import numpy as np
src=Path('arrangements/haruhikage/references/anime.webm')
mp3=Path('build/haruhikage/analysis/春日影_前30秒_5-20kHz每秒随机去除1kHz.mp3')
rate=48000
def decode(path,options):
    data=sp.check_output(['ffmpeg','-v','error','-xerror','-i',path,'-map','0:a:0',*options,'-f','f64le','-'])
    return np.frombuffer(data,'<f8').reshape(30,rate,2)
x=decode(src,['-t','30'])
y=np.empty_like(x)
with mp3.with_name(mp3.name.replace("前30秒","前55秒")).with_suffix(".csv").open() as f:
    starts=[int(row[2]) for row in list(csv.reader(f))[1:31]]
assert len(starts)==30
# Very short taper on the removed signal only to avoid clicks. Correct residuals in the chosen bins.
w=np.ones((rate,1))
w[:12,0]=np.sin(np.linspace(0,np.pi/2,12))**2
w[-12:,0]=w[:12,0][::-1]
for i,lo in enumerate(starts):
    band=slice(lo,lo+1000)
    y[i]=x[i]
    correction=np.zeros((rate//2+1,2),complex)
    for step in range(32):
        correction[band]=np.fft.rfft(y[i],axis=0)[band]
        if np.max(abs(correction[band]))<1e-10:
            break
        y[i]-=w*np.fft.irfft(correction,axis=0)
    assert np.max(abs(np.fft.rfft(y[i],axis=0)[band]))<1e-8
assert np.max(abs(y))<1
sp.run(['ffmpeg','-v','error','-n','-f','f64le','-ar',str(rate),'-ac','2','-i','pipe:0','-c:a','libmp3lame','-b:a','320k','-cutoff','20500',mp3],input=y.astype('<f8').tobytes(),check=True)
z=decode(mp3,[])
assert np.isfinite(z).all()
def energy(block,lo):
    spec=np.fft.rfft(block*np.hanning(rate)[:,None],axis=0)
    return np.sum(abs(spec[lo:lo+1000])**2)
drop=[]
with mp3.with_suffix('.csv').open('x',newline='') as f:
    writer=csv.writer(f)
    writer.writerow(['start_s','end_s','low_Hz_inclusive','high_Hz_exclusive','measured_reduction_dB_Hann_MP3'])
    for i,lo in enumerate(starts):
        reduction=10*np.log10(energy(x[i],lo)/max(energy(z[i],lo),1e-30))
        drop.append(reduction)
        writer.writerow([i,i+1,lo,lo+1000,round(reduction,2)])
print('peak',np.max(abs(z)),'min, median, max reduction (dB)',np.percentile(drop,[0,50,100]))
print(mp3.with_suffix('.csv').read_text())
