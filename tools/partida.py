#!/usr/bin/env python3
"""Cada escena, puesta en la memoria de un MSX recien encendido, y arrancada por donde la arranca su cargador."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402
from maquina import Maquina  # noqa: E402

CODIGO = {"escena1": 0xBAC0, "escena2": 0xC000, "escena3": 0xC200, "escena4": 0xC200, "escena5": 0xA600}


class Partida:
    def __init__(self, nombre="escena1"):
        m = self.m = Maquina()
        self.nombre, self.ve = nombre, None
        m.cuadros(400)
        cg = cinta.parte({"escena5": "cargador4"}.get(nombre, "cargador" + nombre[-1]))
        for a, d in ((0x8000, cinta.parte(nombre)), (0xE800, cg)):
            for i, x in enumerate(d):
                m.mem[a + i] = x
        i = cg.index(b"\x3e\xff\x32\xb1\xfb") if b"\x3e\xff\x32\xb1\xfb" in cg else None
        assert i is not None, nombre
        m.z.pc = 0xE800 + i
        m.z.iff = 1

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()
