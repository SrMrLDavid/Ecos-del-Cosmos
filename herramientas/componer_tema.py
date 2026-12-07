"""Compone la música de la cinemática (pad, campanas de cristal, bajo, riser y choque) y la guarda en OGG.
Uso: python3 componer_tema.py ../juego/audio
Todo se sintetiza con numpy; no usa muestras de nadie. Semilla fija: el resultado es reproducible."""
import sys, subprocess, numpy as np
from scipy.signal import fftconvolve, butter, sosfilt
SR = 32000
DUR = 40.0
IMPACTO = 24.5          # segundo del primer choque (debe coincidir con la cinemática)
rng = np.random.default_rng(20261207)
N = int(SR * DUR)
t = np.arange(N) / SR

def nota(f): return 440.0 * 2 ** ((f - 69) / 12)   # f en MIDI
def env_ar(n, a, r, curva=2.0):
    e = np.ones(n)
    na, nr = int(a * SR), int(r * SR)
    na, nr = min(na, n // 2), min(nr, n // 2)
    e[:na] = np.linspace(0, 1, na) ** curva
    e[n - nr:] = np.linspace(1, 0, nr) ** curva
    return e
def lp(x, fc, orden=2):
    return sosfilt(butter(orden, fc, 'low', fs=SR, output='sos'), x)
def hp(x, fc, orden=2):
    return sosfilt(butter(orden, fc, 'high', fs=SR, output='sos'), x)

L = np.zeros(N); R = np.zeros(N)
def poner(sig, ini, pan=0.0, gan=1.0):
    i = int(ini * SR); j = min(N, i + len(sig))
    if i >= N: return
    s = sig[: j - i] * gan
    L[i:j] += s * np.sqrt((1 - pan) / 2) * 1.4142
    R[i:j] += s * np.sqrt((1 + pan) / 2) * 1.4142

# --- pad: acordes lentos en re dórico, con voces desafinadas y respiración
acordes = [  # (inicio, duración, notas MIDI)
    (0.0, 13.0, [38, 50, 57, 62, 64]),     # Dm add9
    (11.0, 14.0, [34, 50, 57, 62, 65]),    # Bb maj7 (sin tercera: ambiguo)
    (23.0, 9.0, [31, 50, 55, 58, 62]),     # Gm
    (30.0, 10.0, [38, 50, 57, 64, 69]),    # Dsus (cierre abierto)
]
for ini, dur, notas in acordes:
    n = int(dur * SR); tt = np.arange(n) / SR
    for k, m in enumerate(notas):
        f0 = nota(m)
        for d in (-0.07, 0.0, 0.06):                      # desafinación en cents~
            f = f0 * 2 ** (d / 12)
            fase = rng.uniform(0, 2 * np.pi)
            v = np.zeros(n)
            for h, a in ((1, 1.0), (2, 0.45), (3, 0.22), (4, 0.1)):
                v += a * np.sin(2 * np.pi * f * h * tt + fase * h)
            v *= 0.5 + 0.5 * np.sin(2 * np.pi * rng.uniform(0.05, 0.12) * tt + rng.uniform(0, 6))
            v *= env_ar(n, 4.5, 5.0)
            poner(v, ini, pan=np.sin(k * 1.7 + d * 9) * 0.6, gan=0.055 if m > 45 else 0.09)

# --- bajo continuo muy grave
bajo = np.sin(2 * np.pi * nota(26) * t) * (0.5 + 0.5 * np.sin(2 * np.pi * 0.04 * t))
bajo *= env_ar(N, 6, 5)
poner(lp(bajo, 120), 0, 0, 0.18)

# --- viento / polvo cósmico (ruido filtrado que respira)
ruido = lp(rng.standard_normal(N), 1800)
ruido = hp(ruido, 300) * (0.25 + 0.25 * np.sin(2 * np.pi * 0.07 * t + 1.0) ** 2)
poner(ruido * env_ar(N, 5, 6), 0, 0, 0.05)

# --- campanas de cristal: pocas, largas, en escala re dórica pentatónica
escala = [74, 77, 79, 81, 84, 86, 89]       # D5 F5 G5 A5 C6 D6 F6
inicios = [2.0, 5.6, 9.3, 12.8, 16.5, 19.0, 21.7, 27.0, 31.0, 33.4, 36.0]
for ini in inicios:
    m = escala[rng.integers(0, len(escala))]
    f = nota(m); dur = 7.0; n = int(dur * SR); tt = np.arange(n) / SR
    v = (np.sin(2 * np.pi * f * tt) + 0.35 * np.sin(2 * np.pi * f * 2.76 * tt) * np.exp(-tt * 1.4)
         + 0.2 * np.sin(2 * np.pi * f * 5.4 * tt) * np.exp(-tt * 2.5))
    v *= np.exp(-tt * 0.75) * np.minimum(tt * 80, 1)
    poner(v, ini, pan=rng.uniform(-0.8, 0.8), gan=0.07)
    poner(v, ini + 0.37, pan=-0.5, gan=0.03)         # eco corto

# --- ola de sonido: tono que sube y se vuelve más claro (la señal) entre 14 y 24.5
sub = np.arange(int((IMPACTO - 14.0) * SR)); ts = sub / SR
frec = 220 * 2 ** (ts / (IMPACTO - 14.0) * 2.0)
senal = np.sin(2 * np.pi * np.cumsum(frec) / SR) * (ts / ts[-1]) ** 2.2
poner(senal * 0.5, 14.0, 0, 0.05)
shimmer = sum(np.sin(2 * np.pi * (nota(m) + 0.0) * ts) for m in (86, 89, 93, 98))
poner(shimmer * (ts / ts[-1]) ** 3 * 0.25, 14.0, 0, 0.03)

# --- choques: el primero (fuerte) y los siguientes (menores) cada 1.1 s
def choque(ini, fuerza):
    n = int(5.0 * SR); tt = np.arange(n) / SR
    barrido = np.sin(2 * np.pi * np.cumsum(80 * np.exp(-tt * 1.1) + 28) / SR) * np.exp(-tt * 0.9)
    golpe = lp(rng.standard_normal(n), 900) * np.exp(-tt * 3.0)
    crujido = hp(rng.standard_normal(n), 2500) * np.exp(-tt * 9.0) * 0.18
    s = barrido * 0.9 + golpe * 0.6 + crujido
    poner(s, ini, 0, 0.55 * fuerza)
choque(IMPACTO, 1.0)
for i in range(1, 4): choque(IMPACTO + 1.1 * i, 0.45 - 0.08 * i)

# --- reverberación sintética grande (cola de 5 s) y mezcla
n_ir = int(5.0 * SR); ti = np.arange(n_ir) / SR
irL = rng.standard_normal(n_ir) * np.exp(-ti * 1.1); irR = rng.standard_normal(n_ir) * np.exp(-ti * 1.1)
irL = lp(irL, 5000); irR = lp(irR, 5000)
wetL = fftconvolve(L, irL)[:N] / np.sqrt(n_ir) * 0.5
wetR = fftconvolve(R, irR)[:N] / np.sqrt(n_ir) * 0.5
sal = np.stack([L * 0.65 + wetL * 1.0, R * 0.65 + wetR * 1.0], 1)
sal *= env_ar(N, 1.5, 3.0)[:, None]
sal /= np.max(np.abs(sal)) / 0.89
destino = sys.argv[1] if len(sys.argv) > 1 else "."
pcm = (sal * 32767).astype("<i2").tobytes()
subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-f", "s16le", "-ar", str(SR), "-ac", "2", "-i", "-",
                "-c:a", "libvorbis", "-q:a", "3", f"{destino}/tema_cinematica.ogg"], input=pcm, check=True)

# --- sting corto para el montaje rápido (5 s): subida + choque + campana
def sting():
    n = int(5.0 * SR); tt = np.arange(n) / SR
    f = 200 * 2 ** (tt / 2.2 * 2.5); f[tt > 2.2] = f[tt <= 2.2][-1]
    sub_ = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.minimum((tt / 2.2) ** 2, 1) * (tt < 2.4)
    bomba = np.sin(2 * np.pi * np.cumsum(70 * np.exp(-(tt - 2.3).clip(0) * 1.5) + 30) / SR) * np.exp(-(tt - 2.3).clip(0) * 1.2) * (tt >= 2.3)
    camp = np.sin(2 * np.pi * nota(86) * tt) * np.exp(-(tt - 2.4).clip(0) * 1.0) * (tt >= 2.4)
    x = sub_ * 0.25 + bomba * 0.8 + camp * 0.25
    i = np.stack([x, x], 1)
    w = np.stack([fftconvolve(x, irL)[:n], fftconvolve(x, irR)[:n]], 1) / np.sqrt(n_ir) * 0.5
    y = i * 0.7 + w; y /= np.max(np.abs(y)) / 0.85
    return y
y = sting(); pcm = (y * 32767).astype("<i2").tobytes()
subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-f", "s16le", "-ar", str(SR), "-ac", "2", "-i", "-",
                "-c:a", "libvorbis", "-q:a", "3", f"{destino}/sting_salto.ogg"], input=pcm, check=True)
print("ok")
