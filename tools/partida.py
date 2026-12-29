"""El juego en el emulador: el menu, una partida y lo que se fuerza escribiendo en la memoria."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import VUELTA, Maquina  # noqa: E402

BASE = {}
MIRA_MENU = 0xA972                                       # donde el menu mira las teclas


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def hasta(g, *pcs, tope=4000):
    for _ in range(tope):
        p = g.un_cuadro(*pcs)
        if p in pcs:
            return p
    raise RuntimeError("no llega: %04X" % g.pc)


def _pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def arranca():
    if "arranca" not in BASE:
        BASE["g"] = Maquina().carga()
        BASE["arranca"] = BASE["g"].guarda()
    return _pon("arranca")


def menu():
    if "menu" not in BASE:
        g = arranca()
        hasta(g, MIRA_MENU)
        BASE["menu"] = g.guarda()
    return _pon("menu")


def partida():
    """Con el 0 en el menu, al empezar la primera vuelta"""
    if "partida" not in BASE:
        g = menu()
        g.pulsa("0")
        hasta(g, VUELTA)
        g.pulsa()
        BASE["partida"] = g.guarda()
    return _pon("partida")


def vueltas(g, n):
    for _ in range(n):
        hasta(g, VUELTA, tope=400)
