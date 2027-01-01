#!/usr/bin/env python3
"""El BASIC de las cintas, de bytes a texto. Las palabras van en uno o dos bytes; los numeros, ya convertidos; y lo que hay entre comillas,
detras de DATA o de un comentario, letra a letra en el juego de caracteres japones del MSX, con el dakuten y el handakuten sueltos."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

INICIO = 0x8001
T = dict(enumerate(('END FOR NEXT DATA INPUT DIM READ LET GOTO RUN IF RESTORE GOSUB RETURN REM STOP PRINT CLEAR LIST NEW ON WAIT DEF POKE CONT CSAVE '
     'CLOAD OUT LPRINT LLIST CLS WIDTH ELSE TRON TROFF SWAP ERASE ERROR RESUME DELETE AUTO RENUM DEFSTR DEFINT DEFSNG DEFDBL LINE OPEN '
     'FIELD GET PUT CLOSE LOAD MERGE FILES LSET RSET SAVE LFILES CIRCLE COLOR DRAW PAINT BEEP PLAY PSET PRESET SOUND SCREEN VPOKE SPRITE '
     'VDP BASE CALL TIME KEY MAX MOTOR BLOAD BSAVE DSKO$ SET NAME KILL IPL COPY CMD LOCATE TO THEN TAB( STEP USR FN SPC( NOT ERL ERR '
     "STRING$ USING INSTR ' VARPTR CSRLIN ATTR$ DSKI$ OFF INKEY$ POINT > = < + - * / ^ AND OR XOR EQV IMP MOD \\ ").split(), 0x81))
F2 = dict(enumerate(('LEFT$ RIGHT$ MID$ SGN INT ABS SQR RND SIN LOG EXP COS TAN ATN FRE INP POS LEN STR$ VAL ASC CHR$ PEEK VPEEK SPACE$ OCT$ HEX$ LPOS '
     'BIN$ CINT CSNG CDBL FIX STICK STRIG PDL PAD DSKF FPOS CVI CVS CVD EOF LOC LOF MKI$ MKS$ MKD$ ').split(), 0x81))
PALABRAS = sorted([(p, bytes([b])) for b, p in T.items()] + [(p, bytes([0xFF, b])) for b, p in F2.items()], key=lambda q: -len(q[0]))
CON_LINEA = {"RESUME", "GOTO", "GOSUB", "THEN", "ELSE", "RESTORE", "RETURN", "RUN"}

# el juego de caracteres japones del MSX, de 0x80 en adelante
KANA = ("♠♥♣♦○●をぁぃぅぇぉゃゅょっ" "\0あいうえおかきくけこさしすせそ" "\0。「」、・ヲァィゥェォャュョッ" "ーアイウエオカキクケコサシスセソ"
        "タチツテトナニヌネノハヒフヘホマ" "ミムメモヤユヨラリルレロワン゛゜" "たちつてとなにぬねのはひふへほま" "みむめもやゆよらりるれろわん\0\0")
GRAFICOS = dict(enumerate("月火水木金土日年円時分秒百千万π┴┬┤├┼│─┌┐└┘╳大中小", 0x41))           # los que van con un 1 delante
A_LETRA = {0x80 + i: c for i, c in enumerate(KANA) if c != "\0"}
A_BYTE = {c: b for b, c in A_LETRA.items()}


def letras(b):
    """Bytes del juego japones a texto."""
    o, i = "", 0
    while i < len(b):
        if b[i] == 1:
            o += GRAFICOS[b[i + 1]]
            i += 2
            continue
        o += chr(b[i]) if 0x20 <= b[i] < 0x7F else A_LETRA.get(b[i]) or chr(0xE000 + b[i])
        i += 1
    return o


def bytes_de(t):
    g = {c: bytes([1, b]) for b, c in GRAFICOS.items()}
    return b"".join(g[c] if c in g else bytes([ord(c)]) if ord(c) < 0x7F else bytes([ord(c) - 0xE000]) if 0xE000 <= ord(c) < 0xE100 else bytes([A_BYTE[c]]) for c in t)


SONORA = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ", "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
SEMI = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))


def junta(t):
    """Con el dakuten y el handakuten en su letra, como se escribe hoy."""
    o = ""
    for c in t:
        if c == "゛" and o and o[-1] in SONORA:
            o = o[:-1] + SONORA[o[-1]]
        elif c == "゜" and o and o[-1] in SEMI:
            o = o[:-1] + SEMI[o[-1]]
        else:
            o += c
    return o


def real(d):
    """Un numero con decimales: signo y exponente, y dos cifras por byte."""
    v = d[1:].hex().rstrip("0")
    e = (d[0] & 0x7F) - 64
    return (v[:e] + "." + v[e:]).rstrip(".")


LINEA = {}                                                                # donde empieza cada linea -> su numero


def trozos(d):
    """(posicion, bytes, texto) de cada pieza de una linea."""
    i, cita, literal = 0, False, None
    while i < len(d):
        c, a = d[i], i
        if cita or literal:
            if c == 0x22:
                cita = not cita
            if literal == "DATA" and not cita and c == 0x3A:
                literal = None
                continue
            n = 2 if c == 1 else 1
            i += n
            yield a, d[a:i], letras(d[a:i])
            continue
        if c == 0x22:
            cita, i, t = True, i + 1, '"'
        elif c == 0x0D:                                                  # la direccion de una linea, ya buscada (el byte de antes)
            i, t = i + 3, str(LINEA[(d[i + 1] | d[i + 2] << 8) + 1])
        elif c in (0x0E, 0x1C):
            i, t = i + 3, str(d[i + 1] | d[i + 2] << 8)
        elif c == 0x0F:
            i, t = i + 2, str(d[i + 1])
        elif c == 0x0C:
            i, t = i + 3, "&H%X" % (d[i + 1] | d[i + 2] << 8)
        elif c == 0x0B:
            i, t = i + 3, "&O%o" % (d[i + 1] | d[i + 2] << 8)
        elif 0x11 <= c <= 0x1A:
            i, t = i + 1, str(c - 0x11)
        elif c == 0x1D:
            i, t = i + 5, real(d[i + 1:i + 5])
        elif c == 0xFF:
            i, t = i + 2, F2[d[i + 1]]
        elif d[i:i + 3] == b"\x3a\x8f\xe6":
            i, t, literal = i + 3, "'", "REM"
        elif d[i:i + 2] == b"\x3a\xa1":
            i, t = i + 2, "ELSE"
        elif c in T:
            i, t = i + 1, T[c]
            literal = t if t in ("REM", "DATA") else None
        elif 0x20 <= c < 0x7F:
            i, t = i + 1, chr(c)
        else:
            raise ValueError("%02X en %d" % (c, i))
        yield a, d[a:i], t


def lineas(d):
    """d, el programa desde INICIO. Devuelve (direccion, numero, bytes de lo que dice) y donde acaba."""
    r, a = [], INICIO
    while True:
        o = a - INICIO
        sig = d[o] | d[o + 1] << 8
        if not sig:
            return r, a
        assert d[sig - INICIO - 1] == 0
        LINEA[a] = d[o + 2] | d[o + 3] << 8
        r.append((a, d[o + 2] | d[o + 3] << 8, d[o + 4:sig - INICIO - 1]))
        a = sig


def en_literal(p, k):
    """Si la pieza k va entre comillas o en un comentario."""
    cita = False
    for _, z, t in p[:k]:
        if z == b"\x22":
            cita = not cita
        elif not cita and t in ("REM", "'") and z[-1:] in b"\x8f\xe6":
            return True
    return cita
