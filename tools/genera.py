#!/usr/bin/env python3
"""Los listados: de cada parte, el programa BASIC comentado (src/escenaN.lst) y el ensamblador entero (src/escenaN.asm), que vuelve a dar los
mismos 26.624 bytes. Las notas del BASIC estan en src/escenaN.notes; las del codigo maquina, en src/codigo.notes; los textos, en src/textos.txt."""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402
import cinta  # noqa: E402
import dibujos as D  # noqa: E402

B.INICIO = 0x8001
RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(RAIZ, "src")
ESCENAS = tuple(x[0] for x in cinta.PARTES)


def lee(f):
    with open(f, encoding="utf-8") as g:
        return g.read()


def escribe(f, t, modo="w"):
    with open(f, modo) as g:
        g.write(t)


def lineas(n):
    B.LINEA.clear()
    return B.lineas(cinta.parte(n)[1:])


def dice(b):
    return B.junta("".join(t for _, _, t in B.trozos(b)))


def notas(n):
    """Las notas de una parte. Donde faltan, las de la misma linea (mismo texto, sin contar los saltos) de las partes anteriores."""
    hay = [x for _, x, _ in lineas(n)[0]]
    r = {"B": {}, "R": {}, "C": {}, "V": {}}
    for l in lee(os.path.join(SRC, n + ".notes")).split("\n"):
        if not l or l[0] == "#":
            continue
        q, a, t = l.split(" ", 2)
        if q == "V":
            assert a not in r[q], (n, a)
            r[q][a] = t
            continue
        d, _, h = a.partition("-")
        ls = [x for x in hay if int(d) <= x <= int(h or d)]
        assert ls and (h or int(d) in hay), (n, l)
        for x in ls:
            assert x not in r[q], (n, l)
            r[q][x] = t
    if n != "escena1":                                                      # las rutinas comunes: la misma linea, la misma nota
        antes = {}
        for m in ESCENAS[:ESCENAS.index(n)]:
            c = notas(m)["C"]
            antes.update({pelada(b): c[x] for _, x, b in lineas(m)[0] if x in c})
        for _, x, b in lineas(n)[0]:
            if x not in r["C"] and pelada(b) in antes:
                r["C"][x] = antes[pelada(b)]
        v = notas("escena1")["V"]
        for x in set().union(*(variables(b) for _, _, b in lineas(n)[0])) - set(r["V"]):
            if x in "A BA C F I I$ J M$ O O$ OS PA PR$ S SC SL SW T TM TN$ U U$ V V$ VC VS X Y Z".split():
                r["V"][x] = v[x]
    return r


def pelada(b):
    """La linea sin los numeros a los que salta."""
    return "".join("@" if len(z) == 3 and z[0] in (0x0D, 0x0E) else t for _, z, t in B.trozos(b)).replace(" ", "")


def variables(b):
    s, p = "", list(B.trozos(b))
    for k, (_, z, t) in enumerate(p):
        fuera = B.en_literal(p, k) or z == b"\x22" or p[0][1][:1] in (b"\x84", b"\x8f")
        s += " " if fuera or len(z) > 1 or z[0] >= 0x80 or z[0] < 0x20 else t
    return {x[:2] + g for x, g in re.findall(r"([A-Z][A-Z0-9]*)([$!#%]?)", s) if x not in ("AS", "BF")}


# ---------------------------------------------------------------- el codigo maquina
COD = {"escena1": (0xBAC0, 0xBD0F), "escena2": (0xC000, 0xC292), "escena3": (0xC200, 0xC44D), "escena4": (0xC200, 0xC44D), "escena5": (0xA600, 0xA8A5)}
MENSAJES = {"escena1": 0xA900, "escena2": 0xA900, "escena3": 0xA600, "escena4": 0xA600, "escena5": 0x9A00}
ENTRADAS = {"escena5": [0xA600 + 3 * k for k in range(6)]}
DATOS = {"escena1": ((0xBC5C, 2, "cursor", "columna y linea del texto"), (0xBC5E, 4, "nombre_del_ayudante", "Kuroki"), (0xBD0A, 5, "punto_y_color", "la X, la Y y el color de la ultima orden")),
         "escena2": ((0xC1CA, 2, "cursor", "columna y linea del texto"), (0xC1CC, 4, "nombre_del_ayudante", "Shun"), (0xC1D0, 4, "nombre_makiko", "cuando ya se sabe como se llama"), (0xC1D4, 4, "nombre_onna", "una mujer, mientras no se sepa"), (0xC1D8, 6, "nombre_obasan", "la mujer, mientras no se sepa que es la de Masuda"), (0xC1DE, 7, "nombre_masuda_tami", "Tami Masuda"), (0xC28D, 5, "punto_y_color", "la X, la Y y el color de la ultima orden")),
         "escena3": ((0xC39A, 2, "cursor", "columna y linea del texto"), (0xC39C, 4, "nombre_del_ayudante", "Shun"), (0xC448, 5, "punto_y_color", "la X, la Y y el color de la ultima orden")),
         "escena4": ((0xC39A, 2, "cursor", "columna y linea del texto"), (0xC39C, 4, "nombre_del_ayudante", "Shun"), (0xC448, 5, "punto_y_color", "la X, la Y y el color de la ultima orden")),
         "escena5": ((0xA7A3, 2, "cursor", "columna y linea del texto"), (0xA7A5, 4, "nombre_del_ayudante", "Shun"), (0xA851, 5, "punto_y_color", "la X, la Y y el color de la ultima orden"))}
EXTRA2 = {0xC03D: ("nombres_que_cambian", ("cp 25", '"%": la chica del lago')), 0xC052: ("no_es_la_chica", ("cp 40", '"@": la mujer de Masuda'))}


def instrucciones(d, org, entradas):
    """[(direccion, etiqueta, texto)] del codigo que se alcanza, y los equ que hacen falta; con las mismas herramientas de siempre."""
    import subprocess
    t = os.path.join(RAIZ, "work", "trozo")
    escribe(t + ".bin", d, "wb")
    escribe(t + ".entries", "".join("0x%04X\n" % x for x in entradas))
    escribe(t + ".nocode", "# nada\n")
    escribe(t + ".notes", "")
    h = os.path.join(RAIZ, "tools")
    for c in (["z80trace.py", t + ".bin", hex(org), t + ".entries", t, t + ".nocode"], ["mkasm.py", t + ".bin", hex(org), t + ".trace.json", t + ".notes", os.path.join(h, "msx.sym"), t + ".asm", "trozo"]):
        subprocess.run([sys.executable, os.path.join(h, c[0])] + c[1:], check=True, stdout=subprocess.DEVNULL)
    o, equ, et = [], [], None
    for l in lee(t + ".asm").split("\n"):
        m = re.match(r"^(\w+):\s*(?:;.*)?$", l)
        if m:
            et = m.group(1)
            continue
        if re.match(r"^\w+:\s+equ ", l):
            equ.append(l)
            continue
        m = re.match(r"^\t(?!def|org)(.+?)\s*;\s*([0-9a-f]{4})", l)
        if m:
            o.append((int(m.group(2), 16), et, m.group(1)))
            et = None
    return o, equ


def compacta(t):
    t = re.sub(r"\bL_([0-9A-F]{4})", lambda m: m.group(1).lower(), t)
    return re.sub(r"\b0([0-9a-f]{2,4})h", r"\1", t).replace("  ", " ")


def abstracta(t):
    return re.sub(r"\b([89a-e][0-9a-f]{3})\b", "@", compacta(t).replace("la7b2h", "a7b2"))


def notas_codigo(f):
    """[(direccion, nombre, que hace, [(comienzo, comentario)])]"""
    r = []
    for l in lee(os.path.join(SRC, f)).split("\n"):
        if not l or l[0] == "#":
            continue
        if l[0] == "@":
            a, n, *q = l[1:].split(" ", 2)
            r.append((int(a, 16), n, q[0] if q else "", []))
        else:
            r[-1][3].append(tuple(l.split(" ; ", 1)))
    return r


def reparte(ins, notas, extra=None):
    """Cada nota, a su instruccion: dentro de su rutina y en orden."""
    nom, que, com = {}, {}, {}
    dirs = [a for a, _, _ in ins]
    for k, (a, n, q, cs) in enumerate(notas):
        assert a in dirs, hex(a)
        nom[a], que[a] = n, q
        i, f = dirs.index(a), dirs.index(notas[k + 1][0]) if k + 1 < len(notas) else len(dirs)
        for c, t in cs:
            while i < f and not compacta(ins[i][2]).startswith(c):
                i += 1
            assert i < f, (n, c)
            com[dirs[i]] = t
            i += 1
    return nom, que, com


def pasa(de, a, nom, que, com):
    """Las notas de un codigo a otro casi igual: se emparejan las instrucciones, sin mirar las direcciones."""
    import difflib
    x, y = [abstracta(t) for _, _, t in de], [abstracta(t) for _, _, t in a]
    n2, q2, c2 = {}, {}, {}
    for i, j, k in difflib.SequenceMatcher(None, x, y, False).get_matching_blocks():
        for h in range(k):
            s, d = de[i + h][0], a[j + h][0]
            if s in nom:
                n2[d], q2[d] = nom[s], que[s]
            if s in com:
                c2[d] = com[s]
    return n2, q2, c2


BIOS = {0x4A: "lee un byte de la VRAM", 0x4D: "escribe un byte en la VRAM", 0x56: "llena un trozo de VRAM con A", 0x5C: "copia de la RAM a la VRAM", 0x6C: "pantalla de texto de 40 columnas", 0x6F: "pantalla de texto de 32 columnas", 0x8D: "escribe una letra en la pantalla de dibujos", 0x9F: "espera una tecla",
        0xA2: "escribe una letra", 0xAE: "lee un renglon del teclado", 0xC0: "el pitido", 0xCC: "quita las teclas de funcion", 0xE1: "arranca la cinta y busca una cabecera", 0xE4: "lee un byte de la cinta", 0xE7: "para la cinta", 0x11A: "el color de dibujar", 0x129: "el color del borde al rellenar"}
SISTEMA = {0xF3C9: "donde estan los colores en la VRAM", 0xF3CB: "donde estan los dibujos en la VRAM", 0xF3E9: "el color de la letra", 0xF3EA: "el color del fondo", 0xF676: "donde empieza el programa BASIC", 0xF55E: "donde el BASIC guarda lo que se escribe", 0xF6C2: "donde empiezan las variables", 0xF6C4: "donde empiezan las listas",
           0xF6C6: "donde empieza el sitio libre", 0xF7B5: "otra vez, donde empiezan las variables", 0xFAF5: "si ya se sabe como se llama la chica: lo apunta el BASIC", 0xFAF6: "si ya se sabe quien es la mujer: lo apunta el BASIC", 0xFBB1: "que CTRL y STOP no paren el programa", 0xFCB3: "la X de partida", 0xFCB5: "la Y de partida", 0xFCB7: "la X", 0xFCB9: "la Y"}


def automaticos(ins, com, datos):
    """Donde no hay nota: que rutina de la BIOS, que variable del sistema o que dato es."""
    d = {x[0] + i: x[3] for x in datos for i in range(x[1])}
    for a, _, t in ins:
        if a in com:
            continue
        m = re.match(r"(?:call|jp) ([0-9a-f]{4})$", compacta(t))
        if m and int(m.group(1), 16) in BIOS:
            com[a] = BIOS[int(m.group(1), 16)]
        m = re.search(r"\b([a-f][0-9a-f]{3})\b", compacta(t))
        if m and not re.match(r"j|call", t):
            x = int(m.group(1), 16)
            if x in SISTEMA or x in d:
                com[a] = SISTEMA.get(x) or d[x]


def db(b):
    return ",".join("0%02xh" % x for x in b)


def bloque(o, a, b, c="", ancho=16):
    for i in range(0, len(b), ancho):
        o.append("\tdefb %s\t;%04x%s" % (db(b[i:i + ancho]), a + i, "   " + c if c and not i else ""))


def pon_codigo(o, ins, equ, nom, que, com, datos, d, org, fin):
    dirs = {a for a, _, _ in ins}
    nombre = {a: nom.get(a) or "L_%04X" % a for a, e, _ in ins if e or a in nom}
    o += equ
    i, k = org, 0
    while i < fin:
        if i in dirs:
            a, _, t = ins[k]
            assert a == i, (hex(a), hex(i))
            if i in nombre:
                o += [""] + (["; " + que[i][0].upper() + que[i][1:]] if que.get(i) else []) + ["%s:" % nombre[i]]
            t = re.sub(r"\bL_([0-9A-F]{4})\b", lambda m: nombre[int(m.group(1), 16)], t)
            o.append("\t%s\t;%04x%s" % (t, i, "   ; " + com[i] if i in com else ""))
            k += 1
            i = ins[k][0] if k < len(ins) and ins[k][0] - i <= 4 and not any(i < x[0] < ins[k][0] for x in datos) else i + largo_de(t)
            continue
        for x in datos:
            if x[0] == i:
                o += ["", "; " + x[3][0].upper() + x[3][1:], "%s:" % x[2]]
                bloque(o, i, d[i - org:i - org + x[1]])
                i += x[1]
                break
        else:
            raise AssertionError("sin explicar %04x" % i)


# ---------------------------------------------------------------- lo que no usa nadie
RESTOS = {
    "escena1": ((0xA2EC, 0xA900, "resto_1", "Lo que habia en la memoria del autor: trozos de la primera version del programa, con su SAVE, y el cargador en BASIC"), (0xBD0F, 0xC000, "resto_2", "Casi todo, FFh"),
                (0xD891, 0xE800, "resto_3", "Mas memoria del autor: un pedazo del MSX-DOS, con sus mensajes (Terminate batch file...)")),
    "escena2": ((0xA22A, 0xA900, "resto_1", "Memoria del autor: el nombre de sus ficheros (ACT2MSX.BAS) y el principio del programa, repetido"), (0xC292, 0xC400, "resto_2", "Un trozo de datos que no usa nadie"),
                (0xDB22, 0xE800, "resto_3", "Memoria del autor: el cargador en BASIC, con su SAVE")),
    "escena3": ((0x9F74, 0xA600, "resto_1", "Memoria del autor: el nombre de sus ficheros (ACT3MSX.BAS) y el principio del programa, repetido"), (0xC44D, 0xC500, "resto_2", "Un trozo de datos que no usa nadie"),
                (0xE01E, 0xE800, "resto_3", "Memoria del autor: el cargador en BASIC, con su SAVE")),
    "escena4": ((0x9E96, 0xA600, "resto_1", "Memoria del autor: el nombre de sus ficheros (ACT4MSX.BAS) y el principio del programa, repetido"), (0xC44D, 0xC500, "resto_2", "Casi todo, relleno"),
                (0xDBE5, 0xE800, "resto_3", "Memoria del autor: el cargador en BASIC, con su SAVE")),
    "escena5": ((0x9596, 0x9A00, "resto_1", "Memoria del autor: el nombre de sus ficheros (ACT5MSX.BAS, y MACPAC) y el principio del programa, repetido"), (0xA8A5, 0xB000, "resto_2", "Casi todo, FFh"),
                (0xC186, 0xC200, "resto_3", "Un trozo de datos que no usa nadie"), (0xC200, 0xC400, "credito_titulo", "El titulo, en dos lineas de 32 caracteres: lo sube la 1580 del BASIC"),
                (0xC400, 0xC600, "credito_guion", "Guion: Yuji Horii"), (0xC600, 0xC800, "credito_idea_1", "Idea: Fumitaka Kojima"), (0xC800, 0xCA00, "credito_idea_2", "Idea: Hiromi Miyano"), (0xCA00, 0xCC00, "credito_produccion", "Produccion: Gozo Shiozaki"),
                (0xCC00, 0xCE00, "credito_programa", "Programa: Toshiyuki Ueno"), (0xCE00, 0xD000, "credito_colaboracion", "Colaboracion: Shigeto Motoyama"), (0xD000, 0xD600, "imagen_final", "La ultima imagen, seis lineas de 32 caracteres"),
                (0xD600, 0xD620, "letra_fin", "La letra de fin, en cuatro caracteres"), (0xD620, 0xE800, "resto_4", "Memoria del autor: un pedazo del MSX-DOS, con sus mensajes, y el cargador en BASIC")),
}


def mensajes(n):
    m, a = cinta.parte(n), MENSAJES[n]
    o, p = [], a - 0x8000
    while p < COD[n][0] - 0x8000:
        q = m.find(b"\0", p)
        if q < 0 or q >= COD[n][0] - 0x8000:
            q = COD[n][0] - 0x8001
        o.append((p + 0x8000, m[p:q + 1]))
        p = q + 1
    return o


def textos(n):
    r = {}
    for l in lee(os.path.join(SRC, n + ".textos")).split("\n"):
        if l and l[0] != "#":
            k, es, en = l.split("|")
            r[int(k)] = (es, en)
    return r


def original(b):
    return B.junta(B.letras(b.rstrip(b"\0")))


def nombres_dibujos(n):
    r = {}
    for l in lee(os.path.join(SRC, "dibujos.textos")).split("\n"):
        if l and l[0] != "#":
            e, a, c, es, en = l.split("|")
            if "escena" + e == n:
                r[int(a, 16)] = (c, es, en)
    return r


def genera(n):
    m, ls = cinta.parte(n), lineas(n)[0]
    N, T, dib = notas(n), textos(n), nombres_dibujos(n)
    fin = lineas(n)[1]
    lst = ["; Okhotsk ni Kiyu (ASCII, 1985) - %s: el programa BASIC, comentado. Delante, la direccion en la memoria." % n, "; Las variables:"] + [";   %-4s %s" % q for q in sorted(N["V"].items())] + [""]
    asm = ["; " + "=" * 74, "; Okhotsk ni Kiyu (ASCII, 1985) - %s" % n, "; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.", "; " + "=" * 74, "", "\torg 08000h", "", "\tdefb 000h\t;8000   asi empieza siempre un programa BASIC",
           "", "; ===== EL PROGRAMA BASIC: %d lineas. En limpio, src/%s.lst =====" % (len(ls), n)]
    for a, x, b in ls:
        if x in N["B"]:
            lst += ["", "; ===== %s =====" % N["B"][x]]
            asm += ["", "; ===== %s =====" % N["B"][x]]
        if x in N["R"]:
            lst += ["; --- %s" % N["R"][x]]
            asm += ["", "%s:" % N["R"][x]]
        lst.append("; " + N["C"][x])
        asm.append("; " + N["C"][x])
        for k in re.findall(r"USR\((\d+)\)", dice(b)):
            if int(k) in T:
                lst.append(";    mensaje %s: %s" % (k, T[int(k)][0]))
        for k in re.findall(r"USR2\(&H([0-9A-F]{4})\)|PA=&H([0-9A-F]{4})", dice(b)):
            k = int(k[0] or k[1], 16)
            if k in dib:
                lst.append(";    dibujo: %s" % dib[k][1])
        lst.append("%04X  %d %s" % (a, x, dice(b)))
        asm.append("\tdefw 0%04xh,%d\t;%04x   %d" % (m[a - 0x8000] | m[a - 0x7FFF] << 8, x, a, x))
        bloque(asm, a + 4, b + b"\0", dice(b))
    asm += ["", "; No hay mas lineas", "\tdefw 00000h\t;%04x" % fin]
    p = fin + 2
    zonas = [(a, b, "R", (e, c)) for a, b, e, c in RESTOS[n]]
    zonas += [(MENSAJES[n], COD[n][0], "M", None), (COD[n][0], COD[n][1], "C", None), (D.DIBUJOS[n][0], None, "D", None)]
    for a, b, q, v in sorted(zonas, key=lambda z: z[0]):
        assert a == p, (n, hex(a), hex(p))
        if q == "R":
            asm += ["", "; " + v[1], "%s:" % v[0]]
            bloque(asm, a, m[a - 0x8000:b - 0x8000])
        elif q == "M":
            asm += ["", "; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR ====="]
            for k, (x, d) in enumerate(mensajes(n)):
                if d[:1] == b"#" and len(d) > 2:
                    c = "el mismo que el %d" % d[1]
                elif d[:1] == b"*" and len(d) > 2:
                    c = "devuelve %d: el sitio adonde se va" % (d[1] - 0x30)
                else:
                    c = original(d) if k in T else "no lo pide nadie" if len(d) > 1 else "vacio"
                if k in T:
                    asm += ["; %d: %s" % (k, T[k][0])]
                asm.append("mensaje_%d:" % k)
                bloque(asm, x, d, c)
        elif q == "C":
            asm += ["", "; ===== EL CODIGO MAQUINA ====="]
            codigo(asm, n)
        else:
            asm += ["", "; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color ====="]
            for x in D.DIBUJOS[n]:
                asm += ["", "; " + dib[x][1], "dibujo_%04x:" % x]
                for y, z in D.ordenes(m, x):
                    asm.append("\tdefb %s\t;%04x   %s" % (db(z), y, D.texto(z)))
                b = y + 1
        p = b
    assert p == 0xE800, hex(p)
    for s, t in ((n + ".lst", lst), (n + ".asm", asm)):
        with open(os.path.join(SRC, s), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(t) + "\n")
    print("  src/%s.lst y .asm: %d lineas de BASIC, %d mensajes, %d dibujos" % (n, len(ls), len(mensajes(n)), len(D.DIBUJOS[n])))


_MODELO = {}


def modelo(que):
    if que not in _MODELO:
        if que == "codigo":
            a, b = COD["escena5"]
            i, _ = instrucciones(cinta.parte("escena5")[a - 0x8000:b - 0x8000], a, ENTRADAS["escena5"])
            _MODELO[que] = (i,) + reparte(i, notas_codigo("codigo.notes"))
        else:
            i, _ = instrucciones(cinta.parte("cargador4"), 0xE800, [0xE800, 0xE816])
            _MODELO[que] = (i,) + reparte(i, notas_codigo("cargador.notes"))
    return _MODELO[que]


def codigo(asm, n):
    a, b = COD[n]
    d = cinta.parte(n)[a - 0x8000:b - 0x8000]
    ins, equ = instrucciones(d, a, ENTRADAS.get(n, [a, a + 3, a + 6]))
    nom, que, com = pasa(modelo("codigo")[0], ins, *modelo("codigo")[1:])
    for x, (e, (c, t)) in (EXTRA2 if n == "escena2" else {}).items():
        nom[x], que[x] = e, ""
        y = next(i for i, _, z in ins if i >= x and compacta(z).startswith(c))
        com[y] = t
    mano = len(com)
    automaticos(ins, com, DATOS[n])
    print("  el codigo de %s: %d instrucciones, %d comentadas, %d a mano" % (n, len(ins), len(com), mano))
    pon_codigo(asm, ins, equ, nom, que, com, DATOS[n], d, a, b)


def cargador(k):
    n = "cargador%d" % k
    d = cinta.parte(n)
    ins, equ = instrucciones(d, 0xE800, [0xE800] + ([0xE816] if k == 4 else []))
    nom, que, com = pasa(modelo("cargador")[0], ins, *modelo("cargador")[1:])
    asm = ["; El cargador de la cinta %d. Generado por tools/genera.py" % k, "", "\torg 0e800h", ""]
    usados, datos, i = {a for a, _, _ in ins}, [], 0xE800
    dentro = bytearray(len(d))
    for j, (a, _, t) in enumerate(ins):
        s = ins[j + 1][0] if j + 1 < len(ins) else a + 9
        for x in range(a, min(s, a + 4) if s - a <= 4 else a + largo_de(t)):
            dentro[x - 0xE800] = 1
    assert usados
    i = 0
    L = {"SCENE": "el nombre de la escena", "LOG IN": "el titulo", "SORRY": "no se ha podido leer", "TRY AGAIN": "que se puede repetir"}
    while i < len(d):
        if dentro[i]:
            i += 1
            continue
        f = i + 1
        while f < len(d) and not dentro[f] and (d[f - 1] or not d[i]) and (d[i] or not d[f]):     # hasta su cero, o una tira de ceros
            f += 1
        b = d[i:f]
        t = original(b.strip(b"\0")).replace("\x0d", " ").replace("\x0a", " ").strip()
        clave = next((v for q, v in L.items() if q in t), None)
        if d[i:f].rstrip(b"\0") == b"\x3a\x8a" or b[:2] == b"\x3a\x8a":
            c, e = "RUN, ya convertido", "orden_run"
        elif clave:
            c, e = clave, "texto_%x" % (0xE800 + i)
        elif k > 1 and re.search(r"ゃ?パスワード", t):
            c, e = "pide la contrasena", "texto_contrasena"
        elif k > 1 and any(x >= 0x80 for x in b) and len(b.rstrip(b"\0")) in (7, 8):
            c, e = "la contrasena, con uno de mas en cada letra: " + original(bytes(x - 1 for x in b.rstrip(b"\0"))), "contrasena"
        else:
            c, e = "relleno y restos", "resto_%x" % (0xE800 + i)
        datos.append((0xE800 + i, f - i, e, c))
        i = f
    mano = len(com)
    automaticos(ins, com, datos)
    pon_codigo(asm, ins, equ, nom, que, com, datos, d, 0xE800, 0xE800 + len(d))
    with open(os.path.join(SRC, n + ".asm"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(asm) + "\n")
    print("  src/%s.asm: %d instrucciones, %d comentadas, %d a mano" % (n, len(ins), len(com), mano))


def largo_de(t):
    return {"ret": 1, "jp": 3, "jr": 2, "call": 3}[t.split()[0]]


if __name__ == "__main__":
    for n in ESCENAS:
        genera(n)
    for k in range(1, 5):
        cargador(k)
