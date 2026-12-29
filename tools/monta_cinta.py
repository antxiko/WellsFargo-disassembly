#!/usr/bin/env python3
"""La cinta (un TSX), en las dos direcciones.

  prepara   de la cinta a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              ranuras.raw   0xC350  el buscador de RAM
              cargador.raw  0xCB20  busca la RAM, abre las paginas, copia el lector y salta a el
              lector.raw    0x4A38  lee la portada y el juego; en la cinta viene detras del cargador
              paginas.raw   0xCC2F  pone la RAM en cada pagina
              portada.raw   0x84D0  la pantalla de carga y el codigo que la pinta
              juego.raw     0x6000  tres bloques seguidos, hasta 0xE8D0; se entra por 0xA784
              final.raw     0x8000  la escena del final: la lee el propio juego cuando se gana
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "9e9b00e8b963359c1fd9f3eaa7c93595750a74651afa6d677007f7f0fe670db5"
BINS = {7: (("topo",), struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 11: (("cargador", "lector", "paginas"), struct.pack("<HHH", 0xCB20, 0xCC74, 0xCB20)), 13: (("ranuras",), struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
CORTES = {"cargador": (0, 26), "lector": (26, 271), "paginas": (271, None)}
BASIC = {5: "autoejecutable.bas", 9: "carga.bas"}
TROZOS = ((14, "portada", 0, None), (15, "juego", 0, 0x2000), (16, "juego", 0x2000, 0x6351), (17, "juego", 0x6351, None), (18, "final", 0, None))
NOMBRES = {4: b"\xEA" * 10 + b"WELLS ", 6: b"\xD0" * 10 + b"LOGOTO", 8: b"\xEA" * 10 + b"LOAD  ", 10: b"\xD0" * 10 + b"LOAD  ", 12: b"\xD0" * 10 + b"TEST  "}


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 19)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    sale, b = {}, bloques()
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (ms, cab) in BINS.items():
        assert b[n][:6] == cab, ms
        for m in ms:
            x, y = CORTES.get(m, (0, None))
            sale[m] = b[n][6:][x:y]
    for n, m, _x, _y in TROZOS:
        assert b[n] == cierra(0xFF, b[n][1:-1]), n
        sale[m] = sale.get(m, b"") + b[n][1:-1]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    pon = dict(NOMBRES)
    pon.update({n: cab + b"".join(r(m) for m in ms) for n, (ms, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            pon[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    pon.update({n: cierra(0xFF, r(m)[x:y]) for n, m, x, y in TROZOS})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), pon.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return int(h != SHA)


if __name__ == "__main__":
    sys.exit(main())
