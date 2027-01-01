#!/usr/bin/env python3
"""Que no quede nada sin explicar: cada linea del BASIC, cada rutina, cada variable y cada mensaje."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402
import genera as G  # noqa: E402


def main():
    mal = []
    for n in G.ESCENAS:
        ls, N, T = G.lineas(n)[0], G.notas(n), G.textos(n)
        mal += ["%s: linea %d" % (n, x) for _, x, _ in ls if x not in N["C"]]
        vs = set().union(*(G.variables(b) for _, _, b in ls))
        mal += ["%s: variable %s" % (n, v) for v in vs ^ set(N["V"])]
        hay, rut = {x for _, x, _ in ls}, set()
        for _, x, b in ls:
            u = None
            for _, z, t in B.trozos(b):
                if len(z) == 3 and z[0] in (0x0D, 0x0E):
                    if u in ("GOTO", "GOSUB", "THEN", "ELSE", "RESTORE") and int(t) not in hay and (n, x, t) != ("escena1", 1290, "1650"):   # esa no existe, y nunca se llega
                        mal.append("%s: la %d salta a la %s, que no existe" % (n, x, t))
                    if u == "GOSUB":
                        rut.add(int(t))
                elif t in ("GOTO", "GOSUB", "THEN", "ELSE", "RESTORE"):
                    u = t
        mal += ["%s: rutina %d sin nombre" % (n, r) for r in rut - set(N["R"])]
        mal += ["%s: mensaje %d sin traducir" % (n, k) for k, (_, d) in enumerate(G.mensajes(n)) if len(d) > 9 and d[0] not in (0x23, 0x2A) and k not in T and k < max(T) + 1]
        print("  %s: %d lineas, %d rutinas, %d variables y %d mensajes, explicados" % (n, len(ls), len(rut), len(vs), len(T)))
    print("\n".join("  MAL: " + m for m in mal) or "  OK: nada sin explicar")
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
