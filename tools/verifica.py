#!/usr/bin/env python3
"""Ensambla los nueve listados, los compara con lo que carga la cinta y rehace con ellos las cuatro imagenes .cas."""
import hashlib
import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402

PASMO = shutil.which("pasmo") or os.path.expandvars(r"%LOCALAPPDATA%\Programs\pasmo\pasmo.exe")


def ensambla(n):
    o = os.path.join(cinta.RAIZ, "work", n + ".obj")
    subprocess.run([PASMO, "--bin", os.path.join(cinta.RAIZ, "src", n + ".asm"), o], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    with open(o, "rb") as f:
        return f.read()


def rehace(k, hechos):
    """La imagen de la cinta k: lo ensamblado, con las marcas y la cola de la grabacion, que salen del original."""
    b = cinta.bloques(cinta.imagen(k))
    for n, c, j in cinta.PARTES:
        if c == k:
            marca, _, cola = cinta.abre(b[j])
            b[j] = cinta.cierra(marca, hechos[n], cola)
    c = hechos["cargador%d" % k]
    b[1] = b[1][:6] + c + b[1][6 + len(c):]
    return b"".join(cinta.CAB + x for x in b)


def main():
    hechos, mal = {}, 0
    for n in [x[0] for x in cinta.PARTES + cinta.CARGADORES]:
        hechos[n] = ensambla(n)
        bien = hechos[n] == cinta.parte(n)
        mal += not bien
        print("  %-10s %6d bytes  %s" % (n, len(hechos[n]), "iguales" if bien else "DISTINTOS"))
    for k in range(1, 5):
        s = hashlib.sha1(rehace(k, hechos)).hexdigest()
        mal += s != cinta.SHA1[k - 1]
        print("  cinta %d    sha1 %s  %s" % (k, s, "igual" if s == cinta.SHA1[k - 1] else "DISTINTA"))
    print("OK: las cuatro cintas, byte a byte" if not mal else "%d FALLOS" % mal)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
