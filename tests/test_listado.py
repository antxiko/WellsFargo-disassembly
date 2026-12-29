"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"topo": 0x9470, "cargador": 0xCB20, "lector": 0x4A38, "paginas": 0xCC2F, "ranuras": 0xC350, "portada": 0x84D0, "juego": 0x6000, "final": 0x8000}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; WELLS & FARGO - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        """En el repositorio, ni un listado de mas"""
        t = subprocess.run(["git", "-C", RAIZ, "ls-files", "src/*.asm"], capture_output=True, text=True, check=True).stdout.split()
        self.assertEqual({os.path.basename(x)[:-4] for x in t}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["tita" + "nic", "bu" + "zo", "guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola", "score" + " 3020", "metal" + " kid"]
        for f in [os.path.join(RAIZ, x) for x in subprocess.run(["git", "-C", RAIZ, "ls-files", "src", "tools", "Makefile"], capture_output=True, text=True, check=True).stdout.split()]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_las_cuatro_fases(self):
        """41, 61, 81 y 99 pantallas; todas empiezan y acaban en la posta"""
        L = [F.lista(a) for a, _b in F.FASES]
        self.assertEqual([len(x) for x in L], [41, 61, 81, 99])
        self.assertEqual({x[0] for x in L} | {x[-1] for x in L}, {0})
        self.assertEqual({v for x in L for v in x}, set(range(36)))

    def test_cada_pantalla_son_siete_columnas(self):
        for n in range(36):
            self.assertEqual(len(F._tira(F.DECORADOS + 14 * n, 14, 2)), 7, n)

    def test_las_figuras_van_seguidas(self):
        r = sorted((F.w(F.FIGURAS + 2 * n), F.w(F.FIGURAS + 2 * n) + 2 + 2 * F.M[F.w(F.FIGURAS + 2 * n)] * F.M[F.w(F.FIGURAS + 2 * n) + 1]) for n in range(48))
        self.assertEqual((r[0][0], r[-1][1]), (0x8480, 0xA784))
        self.assertTrue(all(a[1] == b[0] for a, b in zip(r, r[1:])))

    def test_las_teclas(self):
        """Espacio, Q, A, O y P; la C, la H, y W, E, S y T. Fila del teclado y bit"""
        m = F.M
        self.assertEqual(bytes(m[0xDD17:0xDD23]), bytes([0xF8, 1, 0xF4, 0x40, 0xF2, 0x40, 0xF4, 0x10, 0xF4, 0x20, 0xF3, 0x20]))
        self.assertEqual(bytes(m[0xB93F:0xB941]), bytes([0xF3, 1]))
        self.assertEqual(bytes(m[0xDDE3:0xDDEB]), bytes([0xF5, 0x10, 0xF3, 4, 0xF5, 1, 0xF5, 2]))

    def test_los_creditos(self):
        t = [F.texto(a) for a in (0xAAFB, 0xAB0B, 0xAB1B, 0xAB29, 0xAB37, 0xAB43, 0xAB5A)]
        self.assertEqual(t, ["PROGRAMADO POR:", "EMILIO MARTINEZ", "GRAFICOS POR:", "KANTXO DESIGN", "MUSICA POR:", "GOMINOLAS", "/ 1988"])

    def test_los_restos_de_otra_version(self):
        """Los ultimos 1.649 bytes del final son codigo del juego: difieren 20, uno de cada 128 porque se estropeo"""
        r = F.FIN[0xB98F:0xC000]
        d = [k for k in range(len(r)) if r[k] != F.M[0xB4BF + k]]
        self.assertEqual((len(r), len(d)), (1649, 20))
        self.assertEqual([0xB98F + k for k in d if r[k] == 0xFF], list(range(0xB9AA, 0xC000, 0x80)))
        self.assertEqual({(F.M[0xB4BF + k] - r[k]) for k in d if r[k] != 0xFF}, {6})

    def test_la_tercera_voz_esta_en_el_final(self):
        self.assertEqual(bytes(F.FIN[0x8DA8:0x8E2F]), bytes(F.M[0xE7C0:0xE847]))
        self.assertNotIn("08da8h", lee("src", "final.asm").lower())

    def test_nadie_lee_si_juegan_dos(self):
        t = [ln.split(";")[0] for ln in lee("src", "juego.asm").splitlines()]
        self.assertEqual({ln.split()[1] for ln in t if "a829h" in ln}, {"(0a829h),a"})


if __name__ == "__main__":
    unittest.main()
