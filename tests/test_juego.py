"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import numpy as np  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

CAYENDO = 0xA8A6


def corre(g, n, *teclas):
    g.pulsa(*teclas)
    for _ in range(n):
        E.nadie(g)
        P.vueltas(g, 1)
    g.pulsa()


def nueva(n=4):
    g = P.partida()
    corre(g, n)
    return g


def vidas(g):
    return [g.mem[a] for a in E.VIDAS]


class Dibujos(unittest.TestCase):
    def test_los_decorados(self):
        """Las 36 pantallas, contra el bufer de puntos y el de colores que llena el juego"""
        for n in range(36):
            g = P.partida()
            E.pon16(g, 0xA801, F.DECORADOS + 14 * n)
            g.llama(0xACF5)
            b = np.unpackbits(np.frombuffer(bytes(g.mem[0xEA00:0xF200]), np.uint8).reshape(64, 32), axis=1)
            k = np.array([[F.color(int(v)) for v in z] for z in np.frombuffer(bytes(g.mem[0xE900:0xEA00]), np.uint8).reshape(8, 32)]).repeat(8, 0).repeat(8, 1)
            self.assertEqual(int((np.where(b, k[:, :, 0], k[:, :, 1])[:, :224] != F.decorado(n)).sum()), 0, n)

    def test_las_tiras_del_suelo(self):
        for n in range(5):
            g = P.partida()
            E.pon16(g, 0xA7FD, F.SUELOS + 28 * n)
            g.llama(0xAEC6)
            self.assertEqual(int((g.indices()[176:192, 16:240] != F.suelo(n)[:, :224]).sum()), 0, n)

    def test_las_figuras(self):
        """Las 48, en columna par y en impar, sobre un fondo de unos: solo cambia donde la mascara lo dice"""
        for n in range(48):
            f = F.figura(n)
            for x in (4, 5):
                g = P.partida()
                g.mem[0xA7F8] = 0
                g.mem[0xEA00:0xFB00] = b"\x55" * 0x1100
                g.llama(0xADE5, a=n, bc=0x20 << 8 | x)
                b = np.unpackbits(np.frombuffer(bytes(g.mem[0xEA00:0xFB00]), np.uint8).reshape(136, 32), axis=1)
                e = np.unpackbits(np.full((136, 32), 0x55, np.uint8), axis=1)
                d = e[32:32 + f.shape[0], 4 * x:4 * x + f.shape[1]]
                d[f != 255] = f[f != 255]
                self.assertEqual(int((b != e).sum()), 0, (n, x))

    def test_la_portada_y_la_taberna(self):
        g = P.Maquina()
        g.carga(0x84D0)
        g.sigue(0x4A4B)
        self.assertEqual(int((g.indices() != F.portada()).sum()), 0)
        P.BASE.clear()
        g = E.ganada()
        g.pulsa("RETURN")
        g.sigue(0x8000)
        g.pulsa()
        P.hasta(g, 0x801D)
        i, t = g.indices().copy(), F.taberna()
        for x, y, an, al in ((224, 120, 24, 40), (144, 24, 112, 48), (112, 56, 24, 48), (0, 73, 112, 7)):
            i[y:y + al, x:x + an] = t[y:y + al, x:x + an]
        self.assertEqual(int((i != t).sum()), 0)


class Reglas(unittest.TestCase):
    def test_siete_puntos_por_pantalla(self):
        g = nueva(30)
        a = bytes(g.mem[0xA809:0xA80C])
        corre(g, 28)
        self.assertEqual((a.hex(), bytes(g.mem[0xA809:0xA80C]).hex()), ("000007", "000014"))

    def test_una_bala_por_pulsacion_y_luego_se_tumba(self):
        g, n = nueva(), 0
        for k in range(16):
            antes = g.mem[0xA867]
            corre(g, 1, "espacio")
            g.pulsa("espacio")
            n += bool(g.mem[0xA867] and not antes)
        self.assertEqual(n, 1)
        self.assertGreaterEqual(g.mem[0xA831], 3)

    def test_tumbado_no_le_dan(self):
        for quien, teclas, baja in ((E.PISTOLERO, (), 1), (E.PISTOLERO, ("espacio",), 0), (E.COCHERO, ("espacio",), 1)):
            g = nueva()
            corre(g, 6, *teclas)
            E.bala(g, quien)
            corre(g, 5, *teclas)
            self.assertEqual(14 - sum(vidas(g)), baja, (hex(quien), teclas))

    def test_el_bache_tira_al_que_va_de_pie(self):
        for teclas, baja in (((), 1), (("espacio",), 0)):
            g = nueva()
            corre(g, 6, *teclas)
            E.bache(g)
            corre(g, 14, *teclas)
            self.assertEqual((14 - sum(vidas(g)), g.mem[E.RAYAS]), (baja, 2), teclas)

    def test_diez_baches(self):
        g, n = nueva(), 0
        while n < 15:
            E.bache(g)
            n += 1
            g.pulsa("espacio")
            for _ in range(24):
                E.nadie(g)
                p = P.hasta(g, P.VUELTA, 0xC43B)
                if p == 0xC43B:
                    break
            if p == 0xC43B:
                break
        self.assertEqual(n, 10)

    def test_el_relevo_es_el_cochero(self):
        """Muere el pistolero: el cochero coge el rifle y el nuevo, las riendas"""
        g = nueva()
        E.bala(g, E.PISTOLERO)
        corre(g, 45)
        self.assertEqual((g.mem[E.COCHERO], g.mem[E.PISTOLERO], vidas(g)), (6, 5, [7, 6]))

    def test_la_c_es_para_el_que_se_queda_solo(self):
        g = nueva()
        corre(g, 2, "C")
        corre(g, 16)
        self.assertEqual((g.mem[E.COCHERO], g.mem[E.PISTOLERO]), (5, 6))
        E.solo_uno(g)
        corre(g, 20)
        self.assertEqual((g.mem[E.COCHERO], g.mem[E.PISTOLERO]), (0, 6))
        x = g.mem[E.COCHE + 1]
        corre(g, 6, "P")
        self.assertEqual(g.mem[E.COCHE + 1], x)                # sin cochero, el coche no obedece
        corre(g, 2, "C")
        corre(g, 16)
        corre(g, 6, "P")
        self.assertEqual((g.mem[E.PISTOLERO], g.mem[E.COCHE + 1]), (5, x + 6))

    def test_cincuenta_puntos(self):
        for prepara, pasos in ((E.bandido, ((("P",), 7), (("P", "espacio"), 1), ((), 6))), (lambda g: E.jinete(g, 6), (((), 2), (("A",), 7), (("A", "espacio"), 1), ((), 7)))):
            g = nueva()
            prepara(g)
            for t, n in pasos:
                corre(g, n, *t)
            self.assertEqual(g.mem[0xA80B] & 0xF0, 0x50)

    def test_el_truco(self):
        """W, E, S y T a la vez, y no de una en una"""
        for t, v in ((("W", "E", "S", "T"), 14), (("W", "E", "S"), 13)):
            g = nueva()
            corre(g, 2, *t)
            E.bala(g, E.PISTOLERO)
            corre(g, 30)
            self.assertEqual(sum(vidas(g)), v, t)
        self.assertEqual(g.mem[0xDDA5], 1)

    def test_el_truco_pinta_una_estrella(self):
        g = nueva()
        corre(g, 2, "W", "E", "S", "T")
        E.bala(g, E.PISTOLERO)
        corre(g, 8)
        self.assertEqual(g.mem[0xA808], 0x0D)                  # 0x30 + 0x0D: el codigo de la estrella

    def test_la_h_lo_cuelga(self):
        g = nueva()
        g.pulsa("H")
        self.assertEqual(g.hasta_pc(0x4A38), 0x4A38)           # el cargador, que sigue en la memoria
        with self.assertRaises((RuntimeError, AssertionError)):
            for _ in range(200):
                if P.hasta(g, P.VUELTA, tope=300):
                    self.fail("ha vuelto")

    def test_dos_vidas_mas_por_fase(self):
        g = nueva()
        E.casi_en_la_posta(g)
        P.hasta(g, 0xC8BA, tope=9000)
        self.assertEqual((vidas(g), g.mem[E.FASE], g.mem[E.RAYAS]), ([9, 9], 2, 0))

    def test_el_azar_solo_da_unas_lineas(self):
        """Con los 128 valores del registro R: de los quince sitios de cada lista, cuantos salen"""
        for rutina, lee, tabla, salen in ((0xBE83, 0xBEAA, 0xBEEA, {11}), (0xBC9A, 0xBCC4, 0xBCFC, {1, 2, 3, 7, 8, 11}), (0xBA91, 0xBAC8, 0xBADA, {1, 2, 3, 4, 7, 8, 10, 11})):
            c = set()
            for r in range(128):
                g = P.partida()
                g.mem[E.BACHES:0xA8A3] = bytes(0xA8A3 - E.BACHES)
                g.mem[0xA7F8] = 0
                g._ref.value = r
                z = g.z
                z.sp -= 2
                g.mem[z.sp], g.mem[z.sp + 1] = 0xF6, 0xFF
                z.pc = rutina
                if g.hasta_pc(0xFFF6, lee) == lee:
                    c.add((z.h << 8 | z.l) - tabla)
            self.assertEqual(c, salen, hex(rutina))

    def test_el_joystick_va_en_el_puerto_que_dejo_la_bios(self):
        """El juego no toca el registro 15: queda el 2"""
        g = P.menu()
        for t in ("1", "2", "RETURN"):
            g.pulsa(t)
            P.cuadros(g, 8)
            g.pulsa()
            P.cuadros(g, 40)
        g.pulsa("0")
        P.hasta(g, P.VUELTA)
        g.pulsa()
        x = g.mem[E.COCHE + 1]
        g.palanca[0] = 0xF7
        P.vueltas(g, 4)
        self.assertEqual(g.mem[E.COCHE + 1], x)
        g.palanca[0], g.palanca[1] = 0xFF, 0xF7
        P.vueltas(g, 4)
        self.assertGreater(g.mem[E.COCHE + 1], x)

    def test_se_acaba_con_los_catorce(self):
        """Siete hombres por jugador: hacen falta catorce balas"""
        g, n, p = nueva(), 0, 0
        for _ in range(1500):
            q = next((a for a in (E.COCHERO, E.PISTOLERO) if g.mem[a] and g.mem[a + 5] == 0xFF), None)
            if q and not g.mem[CAYENDO] and not g.mem[E.BALAS]:
                E.bala(g, q)
                antes = sum(vidas(g))
            E.nadie(g)
            p = P.hasta(g, P.VUELTA, 0xC3DE)
            n += antes - sum(vidas(g))
            antes = sum(vidas(g))
            if p == 0xC3DE:
                break
        self.assertEqual((p, n), (0xC3DE, 14))


if __name__ == "__main__":
    unittest.main()
