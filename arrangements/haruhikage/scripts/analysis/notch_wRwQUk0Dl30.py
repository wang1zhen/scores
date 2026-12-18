import csv, secrets, subprocess as sp
from pathlib import Path
import numpy as np
root=Path('build/haruhikage/analysis')
audio=root/'wRwQUk0Dl30.mka'
rate=96000
n=3*rate
def decode(path,resample=False):
    filt=['-af','aresample=96000:resampler=soxr:precision=33:osf=dbl'] if resample else []
    return np.frombuffer(sp.check_output(['ffmpeg','-v','error','-i',path,*filt,'-f','f64le','-']),'<f8').reshape(-1,2)
x=decode(audio,True)
assert len(x)==5904371*2
wav=root/'春日影_随机带阻_96kHz.wav'
log=wav.with_suffix('.csv')
window=np.ones((n,1))
ramp=np.sin(np.linspace(0,np.pi/2,480))**2
window[:480,0]=ramp
window[-480:,0]=ramp[::-1]
bands=[]
with log.open('x',newline='') as f, sp.Popen(['ffmpeg','-v','error','-n','-f','f64le','-ar',str(rate),'-ac','2','-i','pipe:0','-c:a','pcm_f32le',wav],stdin=sp.PIPE) as encoder:
    writer=csv.writer(f)
    writer.writerow(['start_s','end_s','low_Hz_inclusive','high_Hz_exclusive'])
    for pos in range(0,len(x),n):
        block=x[pos:pos+n]
        low=20000+secrets.randbelow(19991)
        band=slice(low*3,(low+10)*3)
        bands.append(band)
        writer.writerow([pos/rate,round((pos+len(block))/rate,9),low,low+10])
        # Taper only the correction at the joins. Iteratively remove residual band energy.
        y=np.zeros((n,2))
        y[:len(block)]=block
        bins=np.zeros((n//2+1,2),dtype=np.complex128)
        for i in range(8 if len(block)==n else 1):
            bins[band]=np.fft.rfft(y,axis=0)[band]
            y-=window*np.fft.irfft(bins,n,axis=0)
        encoder.stdin.write(y[:len(block)].astype('<f8').tobytes())
    encoder.stdin.close()
    assert encoder.wait()==0
out=decode(wav)
assert out.shape==x.shape and np.isfinite(out).all() and np.max(abs(out))<1
levels=[]
for i,band in enumerate(bands[:-1]):
    z=out[i*n:(i+1)*n]
    levels.append(np.max(abs(np.fft.rfft(z,axis=0)[band]))*2/n)
print('max remaining bin dBFS',20*np.log10(max(levels)), 'peak diff',abs(out-x).max())
assert max(levels)<1e-8
print(log.read_text())
