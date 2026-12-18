from solo import *
s=np.lib.stride_tricks.sliding_window_view(np.pad(x,(384,384)),768)[::32]
a=np.abs(np.fft.rfft(s*np.hanning(768)))**.5
z=np.maximum(a[5:,5:]-a[:-5,5:],0).sum(axis=1)
t=[(i+2)*.002 for i in range(30,len(z)-30) if z[i]==max(z[i-30:i+31]) and z[i]>6]
print(np.round(t,3))
