import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import firwin

FS, TAPS, N = 8000, 16, 256

# Low-pass filter with 1 kHz cutoff, converted to 16-bit fixed point (Q15)
h = np.round(firwin(TAPS, 1000, fs=FS) * 32768).astype(int)

# Test signal: wanted 200 Hz tone plus unwanted 3 kHz tone
t = np.arange(N) / FS
x = np.round(10000*np.sin(2*np.pi*200*t) + 6000*np.sin(2*np.pi*3000*t)).astype(int)

# Integer arithmetic, exactly as the hardware will do it
y = np.convolve(x, h)[:N] >> 15

for name, data in [("coeffs.hex", h), ("input.hex", x), ("expected.hex", y)]:
    with open(name, "w") as f:
        f.writelines(f"{int(v) & 0xFFFF:04x}\n" for v in data)

plt.subplot(2, 1, 1); plt.plot(x); plt.title("Input (200 Hz + 3 kHz)")
plt.subplot(2, 1, 2); plt.plot(y); plt.title("Filtered output")
plt.tight_layout(); plt.savefig("fir_python.png", dpi=150); plt.show()