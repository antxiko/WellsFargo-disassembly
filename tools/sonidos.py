#!/usr/bin/env python3
"""La musica del menu, la del final y los dos efectos. Las musicas: se ejecuta el motor del juego (0xDEFF), se apunta lo que escribe en el PSG y se sintetiza a su ritmo,
una vez por interrupcion, 50 por segundo. Los efectos se graban de una partida: mientras pinta, el juego pierde cuatro interrupciones de cada diez y suenan mas despacio.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
# las del juego; el final lleva su propia copia del motor, 0x5A0E bytes mas abajo
FICHAS, VUELTAS, PON, TOCA, BAJA = 0xE3DD, 0xE475, 0xDEE0, 0xDEFF, 0x5A0E
MENU = ((0, 0xE702), (1, 0xE789), (2, 0xE7C0))
FINAL = ((0, 0x8CEA), (1, 0x8D71))                        # la tercera voz, en 0x8DA8, no se arranca


def toca(voces, final=False, tope=50 * 900):
    """([escrituras de cada paso], por cual vuelve a empezar; None si se calla)"""
    g = P.menu()
    q = BAJA if final else 0
    if final:
        import formatos as F
        g.mem[0x8000:0xC000] = bytes(F.FIN[0x8000:0xC000])
        g.mem[0x89C2:0x8A70] = bytes(0x8A70 - 0x89C2)
    g.z.sp = 0x5000
    for v in range(3):
        g.llama(PON - q, a=v, de=0)
    for v, a in voces:
        g.llama(PON - q, a=v, de=a)
    g.z.iff = 0
    g.al_psg()
    out, vistos = [], {}
    f = FICHAS - q
    for k in range(tope):
        e = bytes(g.mem[f:f + 3 * 46]) + bytes(g.mem[VUELTAS - q:VUELTAS - q + 9]) + bytes(g.mem[0xE467 - q:0xE475 - q])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        g.llama(TOCA - q)
        g.z.iff = 0
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def en_la_partida(vueltas):
    """Lo que escribe el juego en el PSG en cada cuadro, sin enemigos; vueltas: las teclas de cada una"""
    import escenas as E
    g = P.partida()
    P.vueltas(g, 4)
    g.al_psg()
    out = []
    for q in vueltas:
        g.pulsa(*q)
        E.nadie(g)
        while g.un_cuadro(P.VUELTA) is None:
            out.append([(r, v) for _t, r, v in g.al_psg() if r < 14 and r != 7] + [])
            out[-1] = out[-1] + [(7, g.psg[7])]
    return out


def main(d):
    from psg_sintesis import a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, corto=False):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0 if not corto else 0.3)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica_menu", *toca(MENU))
    pon("musica_final", *toca(FINAL, True))
    pon("galope", en_la_partida([()] * 26), None, True)
    pon("disparo", en_la_partida([(), ("espacio",), (), (), (), (), (), ("espacio",), (), (), (), (), (), ("espacio",), (), (), (), ()]), None, True)


if __name__ == "__main__":
    main(sys.argv[1])
