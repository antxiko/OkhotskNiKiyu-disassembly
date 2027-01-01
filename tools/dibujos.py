#!/usr/bin/env python3
"""Los dibujos: listas de ordenes, no puntos. FC c, color; FE x y x y, linea; x y, otra linea desde donde quedo; FD x y, un punto; FA x y x y,
rectangulo relleno; FB x y x y, rectangulo; F9 x y c, rellenar hasta el borde de ese color; FF, fin."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402

LARGO = {0xFF: 1, 0xFE: 5, 0xFD: 3, 0xFC: 2, 0xFB: 5, 0xFA: 5, 0xF9: 4}
ZONA = {"escena1": (0xC000, None), "escena2": (0xC400, None), "escena3": (0xC500, None), "escena4": (0xC500, None), "escena5": (0xB000, None)}


def ordenes(m, a):
    """[(direccion, bytes)] de un dibujo, hasta su FF."""
    o = []
    while True:
        b = m[a - 0x8000]
        n = LARGO.get(b, 2)
        o.append((a, m[a - 0x8000:a - 0x8000 + n]))
        a += n
        if b == 0xFF:
            return o


def texto(b):
    c = b[0]
    if c == 0xFF:
        return "fin"
    if c == 0xFC:
        return "color %d" % b[1]
    if c == 0xFD:
        return "punto en %d,%d" % (b[1], b[2])
    if c == 0xF9:
        return "rellena desde %d,%d con el color %d" % (b[1], b[2], b[3])
    if c in (0xFE, 0xFB, 0xFA):
        return {0xFE: "linea de %d,%d a %d,%d", 0xFB: "rectangulo de %d,%d a %d,%d", 0xFA: "rectangulo lleno de %d,%d a %d,%d"}[c] % tuple(b[1:])
    return "sigue hasta %d,%d" % (b[0], b[1])


DIBUJOS = {                                                                 # los que nombra cada programa, en orden de memoria
    "escena1": (0xC000, 0xC1AF, 0xC2F1, 0xC596, 0xC6F1, 0xC8FF, 0xCA7F, 0xCC0A, 0xCD19, 0xCE9E, 0xD093, 0xD199, 0xD415),
    "escena2": (0xC400, 0xC56F, 0xC790, 0xC8FB, 0xCB89, 0xCD38, 0xCEDD, 0xD0DE, 0xD26B, 0xD3D6, 0xD524, 0xD74D, 0xD82B, 0xD9BF),
    "escena3": (0xC500, 0xC6B8, 0xC8CD, 0xCA0F, 0xCB8B, 0xCCD8, 0xCE61, 0xCFAC, 0xD21B, 0xD345, 0xD514, 0xD703, 0xD8AD, 0xD96C, 0xDA5A, 0xDAB4, 0xDC5E, 0xDDC4, 0xDF06),
    "escena4": (0xC500, 0xC60D, 0xC7C7, 0xC862, 0xC8DC, 0xCB69, 0xCC6B, 0xCCFB, 0xCEAF, 0xCFF3, 0xD19F, 0xD311, 0xD46B, 0xD516, 0xD62A, 0xD70F, 0xD883, 0xDA1B, 0xDB8B),
    "escena5": (0xB000, 0xB0D6, 0xB1EE, 0xB350, 0xB556, 0xB6F7, 0xB884, 0xBB56, 0xBDB6, 0xBED5),
}


def dibuja(p, a, tope=3000):
    """Lo dibuja el propio juego: su rutina de dibujar, con la direccion a como la da el BASIC."""
    from partida import CODIGO
    m = p.m
    m.mem[0xFB00:0xFB04] = (0, 0, a & 255, a >> 8)
    m.z.sp -= 2
    m.pw(m.z.sp, 0xFAF0)
    m.mem[0xFAF0:0xFAF2] = (0x18, 0xFE)
    m.z.a, m.z.h, m.z.l, m.z.pc, m.z.iff = 2, 0xFB, 0, CODIGO[p.nombre] + 6, 1
    assert m.hasta(0xFAF0, tope=tope) == 0xFAF0, hex(a)
