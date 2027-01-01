#!/usr/bin/env python3
"""Las cuatro cintas, de la imagen .cas a lo que se carga en memoria, y al reves.

Cada cara lleva un cargador (BLOAD, E800h) y uno o dos bloques grandes que lee el cargador: dieciseis marcas, de donde a donde va (8000h-E7FFh) y
104 trozos de 256 bytes con su suma detras. Todo ello, con los bits del reves. Detras del ultimo trozo quedan unos bytes de relleno de la grabacion.
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAB = b"\x1f\xa6\xde\xba\xcc\x13}t"
SHA1 = ("899464bb164bfeaee04f34476a0ebd531fbf22a8", "7c3cfa727759b92a58efe5caa32cdf3d8a7e4acd", "4b37a507ecedf13c980efe14a43861352c9b2b8c", "56566e540bebdd6bb13708235d84a1ef32dea947")
PARTES = (("escena1", 1, 3), ("escena2", 2, 3), ("escena3", 3, 3), ("escena4", 4, 3), ("escena5", 4, 5))      # nombre, cinta, que bloque
CARGADORES = tuple(("cargador%d" % k, k, 1) for k in range(1, 5))


def imagen(k):
    with open(os.path.join(RAIZ, "okhotsk%d.cas" % k), "rb") as f:
        return f.read()


def bloques(b):
    p, i = [], b.find(CAB)
    while i >= 0:
        p.append(i)
        i = b.find(CAB, i + 1)
    assert p[0] == 0
    return [b[i + 8:j] for i, j in zip(p, p[1:] + [len(b)])]


def abre(d):
    """Un bloque grande: la marca, lo que va a la memoria y la cola de la grabacion."""
    d = bytes(255 - x for x in d)
    assert len(set(d[:16])) == 1 and d[16:20] == b"\x00\x80\xff\xe7"
    o, i = b"", 20
    for _ in range(104):
        t = d[i:i + 256]
        assert d[i + 256] == sum(255 - x for x in t) & 255
        o, i = o + t, i + 257
    return d[0], o, d[i:]


def cierra(marca, m, cola):
    o = bytes([marca]) * 16 + b"\x00\x80\xff\xe7"
    for i in range(0, 0x6800, 256):
        o += m[i:i + 256] + bytes([sum(255 - x for x in m[i:i + 256]) & 255])
    return bytes(255 - x for x in o + cola)


def parte(nombre):
    for n, k, j in PARTES:
        if n == nombre:
            return abre(bloques(imagen(k))[j])[1]
    for n, k, j in CARGADORES:
        if n == nombre:
            d = bloques(imagen(k))[j]
            return d[6:6 + (d[2] | d[3] << 8) - 0xE800 + 1]
    raise KeyError(nombre)


if __name__ == "__main__":
    os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
    for n in [x[0] for x in PARTES + CARGADORES]:
        with open(os.path.join(RAIZ, "work", n + ".bin"), "wb") as f:
            f.write(parte(n))
        print("  %s: %d bytes" % (n, len(parte(n))))
