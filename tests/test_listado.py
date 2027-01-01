"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo las cintas y los listados."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import cinta  # noqa: E402
import comprueba  # noqa: E402
import dibujos as D  # noqa: E402
import genera as G  # noqa: E402


def densidad(n):
    """Instrucciones y comentadas de un listado; lo que empieza por def son datos."""
    i = c = 0
    for l in G.lee(os.path.join(RAIZ, "src", n + ".asm")).split("\n"):
        m = re.match(r"^\t(?!def|org)(.+?)\t;[0-9a-f]{4}(.*)$", l)
        if m:
            i, c = i + 1, c + (";" in m.group(2))
    return i, c


class Cintas(unittest.TestCase):
    def test_las_cuatro_imagenes(self):
        import hashlib
        for k in range(1, 5):
            self.assertEqual(hashlib.sha1(cinta.imagen(k)).hexdigest(), cinta.SHA1[k - 1])

    def test_abrir_y_cerrar_es_lo_mismo(self):
        for _, k, j in cinta.PARTES:
            b = cinta.bloques(cinta.imagen(k))[j]
            self.assertEqual(cinta.cierra(*cinta.abre(b)), b)


class Listados(unittest.TestCase):
    def test_nada_sin_explicar(self):
        self.assertEqual(comprueba.main(), 0)

    def test_cuarenta_por_ciento_del_codigo_maquina(self):
        for n in G.ESCENAS + tuple(x[0] for x in cinta.CARGADORES):
            i, c = densidad(n)
            self.assertGreaterEqual(100 * c, 40 * i, n)

    def test_mil_quinientas_cuarenta_y_dos_lineas(self):
        self.assertEqual(sum(len(G.lineas(n)[0]) for n in G.ESCENAS), 1542)

    def test_los_dibujos_van_seguidos(self):
        """Setenta y cinco, uno detras de otro y sin un byte entre medias."""
        for n, v in D.DIBUJOS.items():
            m = cinta.parte(n)
            for a, b in zip(v, v[1:]):
                self.assertEqual(D.ordenes(m, a)[-1][0] + 1, b, n)
        self.assertEqual(sum(len(v) for v in D.DIBUJOS.values()), 75)


class Secretos(unittest.TestCase):
    def test_las_contrasenas(self):
        """La que ensena una escena es la que pide el cargador de la siguiente."""
        bien = {2: "かにがくいたい", 3: "きりのましゅうこ", 4: "わたしはまりも"}
        for k, t in bien.items():
            d = cinta.parte("cargador%d" % k)
            self.assertIn(bytes(B_bytes(t, 1)), d)
            self.assertIn(bytes(x - 96 for x in B_bytes(t, 0)), cinta.parte("escena%d" % (k - 1)))

    def test_los_autores_al_telefono(self):
        t = G.lee(os.path.join(RAIZ, "src", "escena1.lst"))
        m = re.search(r"^[0-9A-F]{4}  2770 DATA(.*)$", t, re.M).group(1).split(",")
        self.assertEqual((m[0], m[1], m[3], m[7], m[9]), ("ほりい", "うえの", "みやの", "もとやま", "しおざき"))

    def test_los_restos_de_msx_dos(self):
        self.assertIn(b"Terminate batch file (Y/N)?", cinta.parte("escena1"))

    def test_la_1650_no_existe(self):
        self.assertNotIn(1650, [n for _, n, _ in G.lineas("escena1")[0]])


def B_bytes(t, mas):
    """De hiragana a los bytes del MSX, con el dakuten suelto, y sumando a cada uno."""
    al = {c: b for b, c in B.A_LETRA.items()}
    o = []
    for c in t:
        base = next((x for x, y in B.SONORA.items() if y == c), None)
        o += [al[base], al["゛"]] if base else [al[c]]
    return [x + mas for x in o]


if __name__ == "__main__":
    unittest.main()
