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
# ---- Fase de origen de la vida ----
from scipy.signal import butter, sosfilt
def lpf(x, fc): return sosfilt(butter(2, fc, 'low', fs=SR, output='sos'), x)
# Pulso del Eco: golpe grave y una campana lejana, muy suave.
n = int(SR * 4.0); t = np.arange(n) / SR
gol = np.sin(2 * np.pi * (46 + 30 * np.exp(-t * 7)) * t) * np.exp(-t * 2.2)
ruido = lpf(rng.standard_normal(n), 140) * np.exp(-t * 3.0) * 4.0
camp = np.zeros(n); c = campana(nota(50), 3.2, 0.25); camp[int(0.25 * SR): int(0.25 * SR) + len(c)] += c[: n - int(0.25 * SR)]
guardar(reverb(gol + ruido * 0.5 + camp), "pulso_eco", carpeta)
# Burbuja: chirrido corto ascendente.
n = int(SR * 0.22); t = np.arange(n) / SR
f = 380 + 900 * (t / 0.22) ** 1.5
b = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 14) * np.minimum(1, t / 0.004)
guardar(b, "burbuja", carpeta)
# Ambiente: zumbido grave, rumor del agua y burbujas esporádicas; bucle de 24 s.
D = 24.0; n = int(SR * D); t = np.arange(n) / SR
dron = 0.5 * np.sin(2 * np.pi * 55 * t + 0.4 * np.sin(2 * np.pi * 0.11 * t)) + 0.35 * np.sin(2 * np.pi * 82.6 * t) + 0.18 * np.sin(2 * np.pi * 110.3 * t)
dron *= 0.7 + 0.3 * np.sin(2 * np.pi * t / D * 2)      # ciclos enteros: el bucle no se corta
rum = lpf(rng.standard_normal(n), 260) * (0.6 + 0.4 * np.sin(2 * np.pi * t / D * 3))
amb = dron * 0.6 + rum * 2.0
for _ in range(26):
    i = rng.integers(0, n - int(SR * 0.3)); k = int(SR * rng.uniform(0.08, 0.2)); tt = np.arange(k) / SR
    ff = rng.uniform(300, 700) + 1200 * (tt / 0.2) ** 1.4
    amb[i:i + k] += 0.09 * np.sin(2 * np.pi * np.cumsum(ff) / SR) * np.exp(-tt * 18)
guardar(amb, "ambiente_origen", carpeta)
