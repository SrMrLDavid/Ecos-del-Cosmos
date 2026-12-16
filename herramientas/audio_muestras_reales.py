#!/usr/bin/env python3
"""Muestras de audio a los NIVELES REALES de la Build #8 + mezclas conjuntas + mediciones con sus unidades.

Cadena aplicada a cada sonido (la misma que usa el juego; ver sonido.gd, ajustes.gd y los puntos de llamada):
    muestra  x  db de la receta/catalogo  x  db del punto de llamada  x  volumen del bus (Ajustes por defecto)  x  Master (1.0)
NO se atenua nada mas para la escucha. Para oirlas como en el juego: volumen del reproductor al mismo nivel para todas.
Uso: audio_muestras_reales.py <entrada_wavs_receta> <carpeta_ogg> <salida>
"""
import sys, os, wave, struct, subprocess, json, re, math, glob
import numpy as np
from scipy.signal import resample_poly

ENT, OGG, SAL = sys.argv[1:4]
SR = 44100
AJ = {"maestro": 1.0, "musica": 0.8, "ambiente": 0.8, "efectos": 0.9}      # valores por defecto de Ajustes
bus_db = lambda v: 20 * math.log10(max(v, 1e-4))
G_EFECTO = bus_db(AJ["efectos"]) + bus_db(AJ["maestro"])
G_AMBIENTE = -2.0 + bus_db(AJ["ambiente"]) + bus_db(AJ["maestro"])        # _amb_db = -2 dB en sonido.gd
G_MUSICA = bus_db(AJ["musica"]) + bus_db(AJ["maestro"])
lin = lambda db: 10 ** (db / 20)

def leer_wav(p):
    w = wave.open(p); n = w.getnframes(); sr = w.getframerate()
    d = np.array(struct.unpack('<%dh' % (n * w.getnchannels()), w.readframes(n)), dtype=np.float64) / 32768
    return d.reshape(-1, w.getnchannels()).mean(axis=1), sr

def a44(x, sr):
    if sr == SR: return x
    g = math.gcd(SR, sr); return resample_poly(x, SR // g, sr // g)

def escribir(p, x):
    x = np.asarray(x); assert np.max(np.abs(x)) < 1.0, "recorte: " + p
    pcm = (np.clip(x, -1, 1) * 32767).astype('<i2')
    w = wave.open(p, 'wb'); w.setnchannels(1); w.setframerate(SR); w.setsampwidth(2); w.writeframes(pcm.tobytes()); w.close()

def ogg(nombre):
    t = os.path.join(SAL, "_tmp_" + nombre + ".wav")
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", os.path.join(OGG, nombre + ".ogg"), "-ac", "1", "-ar", str(SR), t], check=True)
    x, _ = leer_wav(t); os.remove(t); return x

def medir(p):
    x, sr = leer_wav(p)
    pico = 20 * math.log10(max(np.max(np.abs(x)), 1e-9)); rms = 20 * math.log10(max(math.sqrt(np.mean(x ** 2)), 1e-9))
    af = "apad=pad_dur=1.0,ebur128=peak=true" if len(x) / sr < 3 else "ebur128=peak=true"
    o = subprocess.run(["ffmpeg", "-nostats", "-i", p, "-af", af, "-f", "null", "-"], capture_output=True, text=True).stderr
    res = o[o.rfind("Summary"):]
    I = re.search(r"I:\s+(-?[\d.]+) LUFS", res); lra = re.search(r"LRA:\s+([\d.]+) LU", res); tp = re.search(r"Peak:\s+(-?[\d.]+) dBFS", res)
    return {"dur_s": round(len(x) / sr, 2), "pico_muestra_dBFS": round(pico, 1), "rms_dBFS": round(rms, 1),
            "LUFS_integrada": float(I.group(1)) if I else None, "pico_verdadero_dBTP": float(tp.group(1)) if tp else None}

os.makedirs(SAL, exist_ok=True)
fuentes = {}
# punto de llamada real de cada efecto (db relativo): celula/menu/aviso
LLAMADA = {"pulso": -6.0, "ui_click": 0.0, "ui_atras": 0.0, "ui_confirmar": 0.0, "ui_error": 0.0, "comer": 0.0, "evolucion": 0.0, "membrana": 0.0, "eco": 0.0, "peligro": 0.0}
efx = {}
for p in sorted(glob.glob(os.path.join(ENT, "efecto_*.wav"))):
    nombre = os.path.basename(p)[7:-4]; x, sr = leer_wav(p); x = a44(x, sr) * lin(LLAMADA.get(nombre, 0.0) + G_EFECTO)
    efx[nombre] = x; escribir(os.path.join(SAL, "01_efecto_%s.wav" % nombre), x)
sting = ogg("sting_salto") * lin(-14.0 + G_EFECTO); escribir(os.path.join(SAL, "01_efecto_sting_cinematica.wav"), sting)
amb = {}
for p in sorted(glob.glob(os.path.join(ENT, "ambiente_*_x3.wav"))):
    h = os.path.basename(p)[9:-7]; x, sr = leer_wav(p); x = a44(x, sr) * lin(G_AMBIENTE); amb[h] = x; escribir(os.path.join(SAL, "02_ambiente_%s_x3.wav" % h), x)
m_origen = ogg("ambiente_origen"); m_cine = ogg("tema_cinematica")
musica_menu = m_origen * lin(-10.0 + G_MUSICA); escribir(os.path.join(SAL, "03_musica_ambiente_origen_menu.wav"), musica_menu)
musica_cine = m_cine * lin(-11.0 + G_MUSICA); escribir(os.path.join(SAL, "03_musica_tema_cinematica.wav"), musica_cine)

# mezclas: celula jugando en cada habitat (ambiente + musica a -16 dB + eventos)
def tile(x, n): return np.tile(x, int(math.ceil(n / len(x))))[:n]
EV = [("pulso", 3.0), ("comer", 5.0), ("comer", 6.2), ("comer", 7.0), ("pulso", 11.0), ("membrana", 12.0), ("eco", 12.0), ("comer", 14.0), ("comer", 15.5), ("evolucion", 19.0), ("pulso", 22.0)]
for h, a in amb.items():
    n = 26 * SR; mix = tile(a, n) + tile(m_origen, n) * lin(-16.0 + G_MUSICA)
    for e, t in EV:
        s = efx[e]; i = int(t * SR); mix[i:i + len(s)] += s[:max(0, n - i)]
    escribir(os.path.join(SAL, "04_mezcla_celula_%s.wav" % h), mix)
# mezcla de la cinematica: musica + sting al final
n = 30 * SR; mix = np.zeros(n); mx = musica_cine[:n]; mix[:len(mx)] += mx; i = 24 * SR; mix[i:i + len(sting)] += sting[:n - i]
escribir(os.path.join(SAL, "04_mezcla_cinematica.wav"), mix)
# mezcla de menu: musica + pulso lejano + clics
n = 24 * SR; mix = tile(m_origen, n) * lin(-10.0 + G_MUSICA)
for e, t, d in [("ui_click", 4.0, 0.0), ("ui_click", 6.0, 0.0), ("pulso", 9.0, -9.0 - (-6.0)), ("ui_confirmar", 15.0, 0.0)]:
    s = efx[e] * lin(d); i = int(t * SR); mix[i:i + len(s)] += s
escribir(os.path.join(SAL, "04_mezcla_menu.wav"), mix)

filas = []
for p in sorted(glob.glob(os.path.join(SAL, "*.wav"))):
    m = medir(p); m["archivo"] = os.path.basename(p); filas.append(m)
json.dump(filas, open(os.path.join(SAL, "mediciones.json"), "w"), indent=1, ensure_ascii=False)
with open(os.path.join(SAL, "MEDICIONES.txt"), "w") as f:
    f.write("Cada columna con su unidad; NO son intercambiables:\n pico_muestra = pico de muestra (dBFS) | rms = nivel RMS del archivo entero (dBFS) | LUFS = sonoridad integrada BS.1770 (efectos cortos medidos con 1 s de silencio detras) | dBTP = pico verdadero\n"
            "Ganancias aplicadas (dB): efectos %.2f, ambiente %.2f, musica %.2f (de los ajustes por defecto 0.9/0.8/0.8 y master 1.0)\n\n" % (G_EFECTO, G_AMBIENTE, G_MUSICA))
    f.write("%-44s %6s %9s %8s %8s %8s\n" % ("archivo", "dur s", "pico dBFS", "RMS dBFS", "LUFS-I", "dBTP"))
    for m in filas: f.write("%-44s %6.2f %9.1f %8.1f %8s %8s\n" % (m["archivo"], m["dur_s"], m["pico_muestra_dBFS"], m["rms_dBFS"], m["LUFS_integrada"], m["pico_verdadero_dBTP"]))
print(open(os.path.join(SAL, "MEDICIONES.txt")).read())
