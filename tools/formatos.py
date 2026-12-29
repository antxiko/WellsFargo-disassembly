"""Los formatos del juego, leidos de los binarios de work/: trozos del decorado, figuras, letras, recorridos, marco, portada y final."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")


def _lee(m, o):
    x = bytearray(65536)
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        d = f.read()
    x[o:o + len(d)] = d
    return x


M, FIN, PORTADA = _lee("juego", 0x6000), _lee("final", 0x8000), _lee("portada", 0x84D0)
LETRAS, SIERRA, TROZOS, SUELO, FIGURAS = 0x5F00, 0x61D8, 0x63D8, 0x8000, 0xAFFA
COLORES = 0xDDA5                                              # el color del MSX para cada uno de los del Spectrum
DECORADOS, SUELOS = 0xCFF7, 0xD1EF                            # las pantallas del decorado, de 14 bytes, y las del suelo, de 28
FASES = ((0xD4BB, 0xD63C), (0xD4E5, 0xD664), (0xD523, 0xD6A0), (0xD575, 0xD5D9))
N_FIGURAS = 48


def w(a, m=M):
    return m[a] | m[a + 1] << 8


def color(v):
    """Tinta y papel en el MSX: 0xDD76"""
    return M[COLORES + (v & 7 | v >> 3 & 8)], M[COLORES + (v >> 3 & 15)]


def puntos(m, a, al, an):
    return np.unpackbits(np.frombuffer(bytes(m[a:a + al * an]), np.uint8).reshape(al, an), axis=1)


def _pieza(a, n):
    """n por n casillas: primero los puntos, por lineas, y detras los colores"""
    p, o = puntos(M, a, 8 * n, n), np.zeros((8 * n, 8 * n), np.uint8)
    for i in range(n * n):
        t, f = color(M[a + 8 * n * n + i])
        y, x = i // n * 8, i % n * 8
        o[y:y + 8, x:x + 8] = np.where(p[y:y + 8, x:x + 8], t, f)
    return o


def trozo(n):
    """32 por 32, del decorado"""
    return _pieza(TROZOS + 144 * (n & 127), 4)


def baldosa(n):
    """16 por 16, de la tira de abajo"""
    return _pieza(SUELO + 36 * (n & 127), 2)


def lista(a):
    """Los numeros de pantalla de una fase, hasta el 0xFF"""
    o = []
    while M[a] != 0xFF:
        o.append(M[a])
        a += 1
    return o


def _tira(a, tam, por):
    """Los trozos de una pantalla: acaban en el que lleva el bit 7"""
    d, o = a, []
    for _ in range(tam // por + 9):
        o.append([M[d + i] & 127 for i in range(por)])
        if any(M[d + i] & 128 for i in range(por)):
            break
        d += por
    return o


def decorado(n):
    """Una pantalla, 14 columnas como mucho de dos trozos, uno encima de otro: 0xAD22"""
    return np.hstack([np.vstack([trozo(a), trozo(b)]) for a, b in _tira(DECORADOS + 14 * n, 14, 2)])


def suelo(n):
    return np.hstack([baldosa(a) for (a,) in _tira(SUELOS + 28 * n, 28, 1)])


def fase(n):
    """Los decorados de la fase, uno detras de otro, y la tira del suelo que corre por debajo al doble de paso"""
    a, b = FASES[n]
    return np.hstack([decorado(k) for k in lista(a)])


def figura(n):
    """1 tinta, 0 papel, 255 transparente. Cada linea: las mascaras y luego los puntos (0xAE70)"""
    a = w(FIGURAS + 2 * n)
    al, an = M[a], M[a + 1]
    x = np.frombuffer(bytes(M[a + 2:a + 2 + 2 * an * al]), np.uint8).reshape(al, 2, an)
    m, p = np.unpackbits(x[:, 0], axis=1), np.unpackbits(x[:, 1], axis=1)
    return np.where(p, 1, np.where(m, 255, 0)).astype(np.uint8)


def portada():
    """La pantalla de carga: 6144 bytes de puntos y 768 colores, como las del Spectrum pero por casillas: 0x84D0"""
    p = np.unpackbits(np.frombuffer(bytes(PORTADA[0x8572:0x9D72]), np.uint8).reshape(768, 8, 1), axis=2)
    o = np.zeros((192, 256), np.uint8)
    for n in range(768):
        v = PORTADA[0x9D72 + n]
        t, f = (PORTADA[0x8562 + (v & 7 | v >> 3 & 8)], PORTADA[0x8562 + (v >> 3 & 15)])
        o[n // 32 * 8:n // 32 * 8 + 8, n % 32 * 8:n % 32 * 8 + 8] = np.where(p[n], t, f)
    return o


def letra(n):
    return puntos(M, LETRAS + 8 * n, 8, 1)


def texto(a, m=M):
    """El color y las letras; la ultima lleva el bit 7"""
    s = ""
    a += 1
    while True:
        s += chr(m[a] & 127)
        if m[a] & 128:
            return s
        a += 1


HUECOS = (13, 39, 49)                                         # los trozos de abajo por donde puede entrar un bandido: 0xBBA4


def huecos(n):
    """Por cuantas columnas de esa pantalla puede entrar un bandido. El ultimo trozo lleva el bit 7 y no cuenta"""
    return sum(M[DECORADOS + 14 * n + 2 * k + 1] in HUECOS for k in range(7))


def sierra():
    return np.where(puntos(M, SIERRA, 16, 32), 15, 1)


def por_columnas(a, al, an):
    """Un dibujo del marcador: linea a linea, AN bytes cada una (0xDCB5)"""
    return puntos(M, a, al, an)


def marcador():
    """Las 24 primeras lineas y las dos columnas de los lados, como quedan al empezar"""
    o = np.zeros((192, 256), np.uint8)
    p = np.hstack([por_columnas(a, 24, an) for a, an in ((0xD6F0, 14), (0xD840, 4), (0xD8A0, 14))])
    for f in range(3):
        for c in range(32):
            t, q = color(M[0xDB40 + 32 * f + c])
            o[8 * f:8 * f + 8, 8 * c:8 * c + 8] = np.where(p[8 * f:8 * f + 8, 8 * c:8 * c + 8], t, q)
    q = por_columnas(0xD9F0, 168, 2)
    for x, cs in ((0, (0x70, 0x30)), (240, (0x30, 0x70))):
        for k, v in enumerate(cs):
            t, g = color(v)
            o[24:, x + 8 * k:x + 8 * k + 8] = np.where(q[:, 8 * k:8 * k + 8], t, g)
    return o


def _spectrum(d):
    """Una pantalla del Spectrum entera, con los colores del final, que no son del todo los del juego: 0x844B"""
    o = np.zeros((192, 256), np.uint8)
    p = np.unpackbits(np.frombuffer(bytes(d[:6144]), np.uint8).reshape(192, 32), axis=1)
    for y in range(192):
        o[y] = p[(y & 0xC0) | (y & 7) << 3 | (y >> 3 & 7)]
    for n in range(768):
        v = d[6144 + n]
        t, f = FIN[0x844B + (v & 7 | v >> 3 & 8)], FIN[0x844B + (v >> 3 & 15)]
        q = o[n // 32 * 8:n // 32 * 8 + 8, n % 32 * 8:n % 32 * 8 + 8]
        q[:] = np.where(q, t, f)
    return o


def taberna():
    return _spectrum(FIN[0x8E2F:0xA92F])


def dibujo_del_final(n):
    a = w(0x81FC + 2 * n, FIN)
    return puntos(FIN, a + 2, FIN[a], FIN[a + 1])
