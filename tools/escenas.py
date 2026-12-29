#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar o para que no salga nadie mas. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def anda(c, *pasos):
    """pasos: (teclas, cuadros)"""
    for t, n in pasos:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


VIDAS, DECORADO, SUELO, FASE, RAYAS = (0xA805, 0xA807), 0xA7FF, 0xA7FB, 0xA83A, 0xA837
COCHERO, PISTOLERO, COCHE = 0xA83D, 0xA846, 0xA84F        # el jugador 1 y el 2, como empiezan
BALAS, BACHES, BANDIDO, JINETE_1, JINETE_2 = 0xA871, 0xA880, 0xA886, 0xA88B, 0xA897
ESPERAS = (0xA82D, 0xA82E, 0xA82F, 0xA830)               # lo que falta para el siguiente bache, bandido y jinetes


def pon16(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def nadie(g):
    """Que no salga nadie mas: las cuatro esperas, altas"""
    for a in ESPERAS:
        g.mem[a] = 250


def estado(g):
    return dict(vidas=[g.mem[a] for a in VIDAS], puntos=bytes(g.mem[0xA809:0xA80C]).hex(), oficios=[g.mem[COCHERO], g.mem[PISTOLERO]], coche=(g.mem[COCHE + 1], g.mem[COCHE + 2]), rayas=g.mem[RAYAS])


SOLO = "se escribe en la memoria para que no salga nadie m\u00e1s"


def corre(nombre, tocado, *pasos, antes=None, cada=2, cola=1.0, solo=False):
    """Una partida, y las teclas: (teclas, vueltas)"""
    @graba(nombre, tocado)
    def f(r):
        g = P.partida()
        nadie(g)
        P.vueltas(g, 3)
        if antes:
            antes(g)
        c = Camara(g, cada=cada)
        for t, n in pasos:
            g.pulsa(*t)
            for _ in range(n):
                if solo:
                    nadie(g)
                c.cuadros(400, P.VUELTA)
        g.pulsa()
        print("  ", estado(g))
        c.guarda(r, cola=cola)


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina()
    g.carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xCB20, 0xE1)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g, cada=2)
    anda(c, ((), 60), (("2",), 10), ((), 60), (("1",), 10), ((), 40), (("RETURN",), 10), ((), 60), (("2",), 10), ((), 40), (("RETURN",), 10), ((), 80))
    c.guarda(r)


@graba("creditos", "nada: se deja el men\u00fa quieto")
def creditos(r):
    g = P.menu()
    P.hasta(g, 0xAA8C, tope=20000)
    c = Camara(g, cada=2)
    c.cuadros(200)
    c.guarda(r)


def bala(g, quien):
    """Una bala enemiga justo debajo de ese hombre, subiendo"""
    g.mem[BALAS:BALAS + 5] = bytes([8, g.mem[quien + 1] + 1, g.mem[quien + 2] + 24, 0, 2])


def bache(g):
    g.mem[BACHES:BACHES + 3] = bytes([9, g.mem[COCHE + 1] + 0x1A, g.mem[COCHE + 2] + 0x28])


def bandido(g):
    g.mem[BANDIDO:BANDIDO + 5] = bytes([11, 0x34, 0x28, 6, 7])


def jinete(g, x=0xF8):
    g.mem[JINETE_1:JINETE_1 + 12] = bytes([14, x, 0x60, 0, 0, 20, 0, 0, 9, 0, 0, 0x40])


def jinete_2(g):
    g.mem[JINETE_2:JINETE_2 + 12] = bytes([14, 0xF8, 0x60, 0, 0, 20, 0, 0, 9, 0, 0, 0x40])


@graba("partida", "nada: jugado con las teclas")
def jugada(r):
    g = P.partida()
    P.vueltas(g, 2)
    c = Camara(g, cada=2)
    for i in range(26):
        for t in ((), ("espacio",), (), ("P",), ("P", "espacio"), ("A",), ("A", "espacio"), ("O",), ("Q", "espacio"))[i % 9:i % 9 + 1]:
            g.pulsa(*t)
            for _ in range(3):
                c.cuadros(400, P.VUELTA)
    g.pulsa()
    print("  ", estado(g))
    c.guarda(r)


corre("lleva_el_coche", SOLO, (("P",), 12), (("A",), 5), (("O",), 12), (("Q",), 10), solo=True)
corre("dispara", SOLO, *[(t, n) for k in ("P", "A", "O", "Q") for t, n in (((k,), 4), ((k, "espacio"), 2), ((), 4))], solo=True)
corre("se_tumba", SOLO, ((), 3), (("espacio",), 14), ((), 5), solo=True)
corre("bala_por_encima", "se pone una bala enemiga justo debajo del pistolero, que ya est\u00e1 tumbado", (("espacio",), 6), (("espacio",), 1), (("espacio",), 6), solo=True)
corre("matan_al_pistolero", "se pone una bala enemiga justo debajo del pistolero", ((), 45), antes=lambda g: bala(g, PISTOLERO), solo=True)
corre("matan_al_cochero", "se pone una bala enemiga justo debajo del cochero", ((), 30), antes=lambda g: bala(g, COCHERO), solo=True)
corre("bache_de_pie", "se pone un bache delante del coche", ((), 42), antes=bache, solo=True)
corre("bache_tumbado", "se pone un bache delante del coche", (("espacio",), 22), antes=bache, solo=True)
corre("bandido", "se pone un bandido a la derecha", ((), 26), antes=bandido, solo=True)
corre("jinete_1", "se pone un jinete a la izquierda", ((), 60), antes=jinete, solo=True)
corre("jinete_2", "se pone un jinete a la izquierda", ((), 116), antes=jinete_2, solo=True, cada=3)
corre("abate_al_jinete", "se pone un jinete al lado del coche", ((), 2), (("A",), 7), (("A", "espacio"), 1), ((), 34), antes=lambda g: jinete(g, 6), solo=True)
corre("abate_al_bandido", "se pone un bandido a la derecha", (("P",), 7), (("P", "espacio"), 1), ((), 8), antes=bandido, solo=True)


def solo_uno(g):
    g.mem[VIDAS[0]] = g.mem[VIDAS[0] + 1] = 0
    bala(g, COCHERO)


corre("cambio_con_la_c", "el jugador 1 se queda sin vidas y se pone una bala justo debajo de \u00e9l", ((), 18), (("P",), 4), (("C",), 2), ((), 16), (("P",), 6), solo=True, antes=solo_uno)


def ultimo_bache(g):
    g.mem[RAYAS] = 17
    bache(g)


@graba("coche_roto", "se dejan al coche dos rayas y se pone un bache delante")
def coche_roto(r):
    g = P.partida()
    nadie(g)
    P.vueltas(g, 3)
    ultimo_bache(g)
    c = Camara(g, cada=2)
    c.cuadros(1100)
    c.guarda(r, cola=2.0)


@graba("os_eliminan", "se dejan los dos hombres sin vidas de reserva y se pone una bala debajo de cada uno")
def os_eliminan(r):
    g = P.partida()
    nadie(g)
    P.vueltas(g, 3)
    for a in VIDAS:
        g.mem[a], g.mem[a + 1] = 1, 1
    bala(g, PISTOLERO)
    c = Camara(g, cada=2)
    for i in range(60):
        nadie(g)
        c.cuadros(400, P.VUELTA)
        if g.mem[VIDAS[0]] == 1 and i > 8 and not g.mem[0xA8A6]:
            for q in (COCHERO, PISTOLERO):
                if g.mem[q] == 5:
                    bala(g, q)
        if g.pc != P.VUELTA:
            break
    c.cuadros(500)
    print("  ", estado(g), hex(g.pc))
    c.guarda(r, cola=2.0)


def casi_en_la_posta(g, fase=1):
    g.mem[FASE] = fase
    pon16(g, DECORADO, 0xD4E3)                                # la penultima pantalla de la fase 1


@graba("posta", "se salta a la \u00faltima pantalla de la primera fase")
def posta(r):
    g = P.partida()
    nadie(g)
    P.vueltas(g, 3)
    casi_en_la_posta(g)
    c = Camara(g, cada=3)
    c.cuadros(9000, 0xC8BA)
    c.cuadros(60)
    print("  ", estado(g), "fase", g.mem[FASE])
    c.guarda(r, cola=2.0)


def ganada():
    g = P.partida()
    nadie(g)
    P.vueltas(g, 3)
    casi_en_la_posta(g, 4)
    P.hasta(g, 0xC697, tope=9000)
    return g


@graba("final", "se salta a la posta de la cuarta fase; el final se carga de la cinta con RETURN")
def final(r):
    g = ganada()
    c = Camara(g, cada=2)
    c.cuadros(60)
    g.pulsa("RETURN")
    g.sigue(0x8000)
    g.pulsa()
    c.cuadros(700)
    P.hasta(g, 0x802B, tope=20000)
    c.cuadros(400)
    c.guarda(r, cola=2.0)


@graba("truco", "nada en las vidas: se pulsan W, E, S y T a la vez; luego se pone una bala debajo del pistolero")
def truco(r):
    g = P.partida()
    nadie(g)
    P.vueltas(g, 3)
    c = Camara(g, cada=2)
    g.pulsa("W", "E", "S", "T")
    c.cuadros(30)
    g.pulsa()
    bala(g, PISTOLERO)
    for _ in range(30):
        nadie(g)
        c.cuadros(400, P.VUELTA)
    print("  ", estado(g))
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
