#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

FUENTE = "C:/Windows/Fonts/arialbd.ttf"
POR_FILA = 8                                                  # pantallas en cada fila del plano de una fase
PASO = (228, 90)                                              # lo que ocupa cada una, con su numero


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def tira(figs, s=4, hueco=6, fondo=11):
    """Figuras en fila, negras y amarillas como sobre el camino"""
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), fondo, np.uint8)
    x = hueco
    for f in figs:
        d = o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]]
        v = np.where(f == 1, 1, np.where(f == 0, 11, 255))
        d[v != 255] = v[v != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def plano(n):
    """Todas las pantallas de la fase, en filas de ocho y con su numero"""
    L = F.lista(F.FASES[n][0])
    filas = (len(L) + POR_FILA - 1) // POR_FILA
    im = Image.new("RGB", (POR_FILA * PASO[0], filas * PASO[1]), (12, 12, 18))
    d, f = ImageDraw.Draw(im), ImageFont.truetype(FUENTE, 15)
    for i, k in enumerate(L):
        x, y = i % POR_FILA * PASO[0] + 2, i // POR_FILA * PASO[1] + 22
        im.paste(dibuja(F.decorado(k)), (x, y))
        d.text((x + 4, y - 20), str(i + 1), font=f, fill=(255, 230, 0) if i in (0, len(L) - 1) else (200, 200, 215))
    return im


def grupo_de_salida():
    """El coche, los caballos, las ruedas y los dos hombres, en su sitio (0xB1A8), sobre el camino"""
    o = np.full((96, 144), 11, np.uint8)
    for n, x, y in ((15, 0, 24), (19, 72, 36), (16, 8, 56), (16, 40, 56), (32, 56, 16), (24, 16, 0)):
        f = F.figura(n)
        d = o[y:y + f.shape[0], x:x + f.shape[1]]
        d[f == 1], d[f == 0] = 1, 11
    return o


TIRAS = {"cochero": (32, 33, 34), "pistolero": (24, 25, 26, 27, 28, 29, 30, 31), "pistolero_tumbado": (35, 36), "hombre_que_cae": (37,), "relevo": (45, 46), "caballos": (19, 20, 21), "ruedas": (16, 17, 18), "coche": (15,),
         "bandido_1": (0, 1, 2), "bandido_2": (3, 4, 5), "caballo_del_jinete": (6, 7, 8), "jinete": (9, 10, 12, 13), "jinete_que_cae": (14,), "baches": (22, 23), "bala": (47,), "jinete_que_no_sale": (11,), "gente_a_pie": (38, 39, 40, 41, 42, 43),
         "portezuela": (44,)}


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size), flush=True)
    por = F.portada()
    pon("pantalla_carga", dibuja(por, 2))
    pon("firma_kantxo", dibuja(por[176:192, 0:40], 8))
    for n in range(4):
        pon("plano_fase%d" % (n + 1), plano(n))
    for n in range(36):
        pon("pantalla_%02d" % n, dibuja(F.decorado(n), 2))
    pie = np.zeros((5 * 36, 10 * 36), np.uint8)
    for n in range(50):
        pie[n // 10 * 36 + 2:n // 10 * 36 + 34, n % 10 * 36 + 2:n % 10 * 36 + 34] = F.trozo(n)
    pon("trozos", dibuja(pie, 2))
    s = np.zeros((5 * 20, 448), np.uint8)
    for n in range(5):
        s[n * 20 + 2:n * 20 + 18] = F.suelo(n)
    pon("suelos", dibuja(s, 2))
    pon("sierra", dibuja(np.hstack([F.sierra(), F.sierra()]), 2))
    pon("diligencia", dibuja(grupo_de_salida(), 4))
    pon("marcador", dibuja(F.marcador()[:24], 3))
    pon("taberna", dibuja(F.taberna(), 2))
    pon("bailarinas", dibuja(np.vstack([np.where(F.dibujo_del_final(k), 1, 14) for k in range(5)]), 2))
    pon("camarero_y_pianista", dibuja(np.hstack([np.where(np.vstack([F.dibujo_del_final(k), np.zeros((48 - F.dibujo_del_final(k).shape[0], 24), np.uint8)]), 1, 14) for k in (8, 9, 10, 5, 6, 7)]), 4))
    o = np.full((3 * 10, 20 * 10), 1, np.uint8)
    for n in range(32, 91):
        k = n - 32
        o[k // 20 * 10 + 1:k // 20 * 10 + 9, k % 20 * 10 + 1:k % 20 * 10 + 9] = np.where(F.letra(n), 15, 4)
    pon("letras", dibuja(o, 4))
    o = np.full((10, 80), 1, np.uint8)
    for k, n in enumerate((59, 60, 61, 62, 63, 64, 81, 87)):
        o[1:9, k * 10 + 1:k * 10 + 9] = np.where(F.letra(n), 15, 4)
    pon("letras_sin_usar", dibuja(o, 8))
    for n, L in TIRAS.items():
        pon(n, tira([F.figura(k) for k in L]))


if __name__ == "__main__":
    main(sys.argv[1])
