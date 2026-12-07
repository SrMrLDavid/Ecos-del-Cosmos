"""Sonidos del primer mundo jugable: baliza del Eco (pulso en bucle) y eco recogido. Todo sintetizado con numpy.
Uso: python3 componer_sonidos_mundo.py ../juego/audio"""
import sys, subprocess, numpy as np
from scipy.signal import fftconvolve
SR = 32000
rng = np.random.default_rng(20261207)
def nota(m): return 440.0 * 2 ** ((m - 69) / 12)
def campana(f, dur, gan=1.0):
    t = np.arange(int(SR * dur)) / SR
    s = np.zeros_like(t)
    for k, (r, a, d) in enumerate([(1, 1.0, 1.0), (2.76, 0.45, 1.6), (5.4, 0.2, 2.6), (0.5, 0.35, 0.6)]):
        s += a * np.sin(2 * np.pi * f * r * t) * np.exp(-t * d * 2.2)
    s *= np.minimum(1, t / 0.004)
    return s * gan
def reverb(x, seg=2.5):
    n = int(SR * seg); t = np.arange(n) / SR
    ir = rng.standard_normal(n) * np.exp(-t * 2.4)
    y = fftconvolve(x, ir * 0.05)[: len(x)]
    return x * 0.7 + y
def guardar(sig, nombre, carpeta):
    sig = sig / (np.max(np.abs(sig)) + 1e-9) * 0.8
    pcm = (np.clip(sig, -1, 1) * 32767).astype('<i2')
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-f", "s16le", "-ar", str(SR), "-ac", "1", "-i", "-", "-c:a", "libvorbis", "-q:a", "3", f"{carpeta}/{nombre}.ogg"], input=pcm.tobytes(), check=True)
carpeta = sys.argv[1]
# Baliza: dos notas que se responden (eco), 4 s, bucle sin corte (la cola de la reverb se pliega al inicio).
N = int(SR * 4.0)
x = np.zeros(N + SR * 3)
for ini, m, g in [(0.0, 62, 1.0), (0.45, 69, 0.55), (1.0, 62, 0.28), (1.45, 69, 0.18)]:
    c = campana(nota(m), 2.2, g); i = int(ini * SR); x[i:i + len(c)] += c
x = reverb(x)
bucle = x[:N].copy(); cola = x[N:]; bucle[: len(cola)] += cola
guardar(bucle, "baliza_eco", carpeta)
# Eco recogido: acorde ascendente brillante.
y = np.zeros(int(SR * 4.5))
for k, m in enumerate([62, 69, 74, 78, 81]):
    c = campana(nota(m), 3.0, 0.8); i = int(0.12 * k * SR); y[i:i + len(c)] += c
guardar(reverb(y), "eco_recogido", carpeta)
