#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos los traza la rutina del propio juego, uno a uno. Las escenas y las musicas salen
de poner la cinta en la memoria y cambiar una linea del BASIC por un GOTO a la que interesa.
Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
import basic as B  # noqa: E402
import dibujos as D  # noqa: E402
import genera as G  # noqa: E402
from maquina import imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))


def salta(p, linea, orden):
    """En esa linea del BASIC, otra cosa: los bytes de la orden, y espacios."""
    m = p.m
    B.INICIO = 0x8001
    for a, n, b in B.lineas(bytes(m.mem[0x8001:0xE800]))[0]:
        if n == linea:
            assert len(orden) <= len(b), (n, len(b))
            for i in range(len(b)):
                m.mem[a + 4 + i] = orden[i] if i < len(orden) else 0x20
            return
    raise KeyError(linea)


def goto(n):
    return bytes((0x89, 0x0E, n & 255, n >> 8))


def gosub(n):
    return bytes((0x8D, 0x0E, n & 255, n >> 8, 0x3A, 0x90))


def empieza(n):
    p = J.Partida(n)
    p.cuadros(200)
    if n == "escena1":
        p.m.pulsa("espacio")
        p.cuadros(60)
        p.m.pulsa()
    p.cuadros(900)
    return p


def dibujos():
    for n in G.ESCENAS:
        p = empieza(n)
        for a, (clave, _, _) in G.nombres_dibujos(n).items():
            D.dibuja(p, a)
            p.cuadros(2)
            im = imagen(p.m.indices()).convert("RGB")
            if clave == "titulo":
                im.crop((0, 0, 256, 128)).resize((512, 256), Image.NEAREST).save(os.path.join(CAR, "d-titulo.png"), optimize=True)
                continue
            im.crop((8, 8, 144, 120)).resize((272, 224), Image.NEAREST).save(os.path.join(CAR, "d-%s.png" % clave), optimize=True)


def trazo():
    p = empieza("escena2")
    p.ve = v = Cinta(p.m, 5)
    m = p.m
    m.mem[0xFB00:0xFB04] = (0, 0, 0xFB, 0xC8)
    m.z.sp -= 2
    m.pw(m.z.sp, 0xFAF0)
    m.mem[0xFAF0:0xFAF2] = (0x18, 0xFE)
    m.z.a, m.z.h, m.z.l, m.z.pc = 2, 0xFB, 0, J.CODIGO[p.nombre] + 6
    while m.z.pc not in (0xFAF0, 0xFAF1) and len(v.t) < 200:
        p.cuadros(1)
    gif(v.t, "trazo", (8, 8, 144, 120), 2, pausa=1500)


def pantallas():
    p = J.Partida("escena1")
    p.cuadros(250)
    png(p.m, "intro")
    for n, t in (("escena1", 700), ("escena3", 500), ("escena4", 400)):
        p = empieza(n)
        p.cuadros(t)
        png(p.m, "menu" + n[-1])
    p = J.Partida("escena1")
    salta(p, 320, goto(1510))
    p.cuadros(200)
    p.m.pulsa("espacio")
    p.cuadros(60)
    p.m.pulsa()
    p.cuadros(500)
    png(p.m, "contrasena")


def carteles():
    """Los dos dibujos que se acaban de escribir desde el BASIC: el folleto, con su telefono, y el cartel del musgo."""
    p = J.Partida("escena1")
    salta(p, 320, goto(1350))
    p.cuadros(200)
    p.m.pulsa("espacio")
    p.cuadros(60)
    p.m.pulsa()
    p.cuadros(700)
    imagen(p.m.indices()).convert("RGB").crop((8, 8, 144, 120)).resize((272, 224), Image.NEAREST).save(os.path.join(CAR, "d-folleto.png"), optimize=True)
    p = J.Partida("escena3")
    salta(p, 120, goto(610))
    p.cuadros(1200)
    for c in ("d-cartel", "d-cartel2"):
        imagen(p.m.indices()).convert("RGB").crop((8, 8, 144, 120)).resize((272, 224), Image.NEAREST).save(os.path.join(CAR, c + ".png"), optimize=True)


def final():
    p = J.Partida("escena5")
    salta(p, 110, goto(1510))
    vistas = []
    p.cuadros(40)
    t = Cinta(p.m, 30)
    for _ in range(5200):
        p.cuadros(1)
        s = bytes(p.m.vram[0x1000:0x1800])
        if s not in vistas:
            vistas.append(s)
        t()
    ims, vistos = [], set()
    for c, ix in t.t:
        s = bytes(np.asarray(ix).tobytes())
        if s in vistos or not any(x for x in s):
            continue
        vistos.add(s)
        im = imagen(ix).convert("RGB").crop((0, 120, 256, 192))
        if len(im.getcolors()) == 2:
            ims.append(im)
    print("creditos:", len(ims))
    ims = [i.resize((512, 144), Image.NEAREST) for i in ims]
    ims[0].save(os.path.join(CAR, "creditos.gif"), save_all=True, append_images=ims[1:], duration=2200, loop=0, optimize=False, disposal=1)
    ims[1].save(os.path.join(CAR, "horii.png"), optimize=True)
    p.m.pulsa("espacio")
    p.cuadros(60)
    p.m.pulsa()
    p.cuadros(200)
    png(p.m, "ultima")


def sonidos():
    def suena(nombre, n, linea, orden, tope, antes=0):
        p = J.Partida(n)
        salta(p, linea, orden)
        if n == "escena1":
            p.cuadros(200)
            p.m.pulsa("espacio")
            p.cuadros(40)
            p.m.pulsa()

        def corre():
            m = p.m
            k, callado = 0, 0
            while k < tope and callado < 60:
                m.cuadros(1)
                k += 1
                hay = any(m.psg[r] & 15 for r in (8, 9, 10)) or m.mem[0xFB3F]
                callado = 0 if hay or k < antes else callado + 1
        graba(p.m, nombre, corre)
    suena("titulo", "escena1", 270, gosub(20000), 3600, 120)
    suena("geisha", "escena3", 100, goto(2020), 3600, 120)
    suena("final", "escena5", 110, goto(1580), 6000, 120)
    suena("timbre", "escena1", 270, gosub(2910), 1200, 120)


TODO = (dibujos, trazo, pantallas, carteles, final, sonidos)
if __name__ == "__main__":
    os.makedirs(CAR, exist_ok=True)
    os.makedirs(SON, exist_ok=True)
    for f in TODO:
        if len(sys.argv) < 4 or f.__name__ in sys.argv[3:]:
            f()
