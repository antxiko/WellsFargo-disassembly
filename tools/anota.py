#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/<modulo>.mano) y los nombres de las variables (src/variables.txt).

Lo escrito a mano manda. Lo demas se comenta solo: la llamada, con lo que hace la rutina; el acceso a una variable, con su nombre; lo que va
con IX o IY, con el campo de la ficha; los puertos y la BIOS; y los operandos
que el propio juego cambia sobre la marcha. Lo que en otro modulo es la misma instruccion en el mismo sitio hereda su comentario.
Uso: anota.py              escribe las notas
     anota.py --faltan     ademas cuenta las que quedan sin comentar
     anota.py MOD A-B      ensenia lo que falta en ese tramo
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402
from contexto import Contexto, generico  # noqa: E402
import valores  # noqa: E402
from valores import Valores  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"cargador": 0xCB20, "lector": 0x4A38, "paginas": 0xCC2F, "ranuras": 0xC350, "portada": 0x84D0, "juego": 0x6000, "final": 0x8000}
COPIA = {"final": "juego"}
PARTES = ("juego", "final")
VOZ = {0: "el principio de la partitura", 1: "el principio, byte alto", 2: "por donde va la partitura", 3: "por donde va, byte alto", 4: "lo que queda de la nota", 5: "lo que queda, byte alto", 6: "la duracion de las notas", 7: "la duracion, byte alto", 8: "si hay tono o ruido", 9: "el volumen", 0xA: "el periodo", 0xB: "el periodo, byte alto",
       0xC: "espera del volumen", 0xD: "espera del volumen, parte 2", 0xE: "escalones de volumen que quedan", 0xF: "escalones que quedan, parte 2", 0x10: "espera del tono", 0x11: "espera del tono, parte 2", 0x12: "espera del tono, parte 3", 0x13: "escalones de tono que quedan", 0x16: "cuantos escalones de volumen",
       0x18: "cuantos escalones de tono", 0x1B: "lo que suma cada escalon de volumen", 0x1D: "lo que suma cada escalon de tono", 0x20: "cuadros por escalon de volumen", 0x22: "cuadros por escalon de tono", 0x2A: "lo que suma la envolvente al volumen", 0x2B: "lo que suma la envolvente al periodo", 0x2C: "lo que suma al periodo, byte alto", 0x2D: "que envolventes dan vueltas"}
CANAL = VOZ
RUIDO = {0: "espera del ruido", 1: "espera del ruido, parte 2", 2: "escalones del ruido que quedan", 4: "cuantos escalones de ruido", 6: "lo que suma cada escalon de ruido", 8: "cuadros por escalon de ruido"}
HOMBRE = {0: "su oficio: 5, cochero; 6, pistolero; 0, ya no esta", 1: "su columna", 2: "su linea", 4: "hacia donde apunta", 5: "lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada", 6: "por donde va su guion", 7: "su guion, byte alto", 8: "su figura"}
GRUPO = {0: "su clase", 1: "su columna", 2: "su linea", 3: "su paso"}
BALA = {0: "si hay bala", 1: "la columna de la bala", 2: "la linea de la bala", 4: "hacia donde va la bala"}
BACHE = {0: "si hay bache, y de que clase", 1: "la columna del bache", 2: "la linea del bache"}
BANDIDO = {0: "si hay bandido, y de que clase", 1: "la columna del bandido", 2: "la linea del bandido", 3: "lo que le falta para disparar", 4: "hacia donde dispara"}
JINETE = {0: "si hay jinete", 1: "la columna del jinete", 2: "la linea del jinete", 3: "el paso del caballo", 4: "hacia donde dispara", 5: "lo que le falta para disparar", 6: "una vuelta si y otra no", 7: "si va muerto", 8: "la figura del hombre", 9: "si se retira", 0xA: "sin uso", 0xB: "lo que aguanta antes de retirarse"}
ROTO = {0: "lo que se mueve el coche a lo ancho", 1: "lo que se mueve el coche a lo alto", 2: "lo que se mueve una rueda a lo ancho", 3: "lo que se mueve una rueda a lo alto", 4: "lo que se mueve la otra rueda a lo ancho", 5: "lo que se mueve la otra rueda a lo alto"}
CAIDO = {0: "la figura del que cae", 1: "la columna del que cae", 2: "la linea del que cae", 3: "por donde va el guion", 4: "el guion, byte alto"}
RUIDO = {0: "espera del ruido", 1: "espera del ruido, parte 2", 2: "escalones del ruido que quedan", 4: "cuantos escalones de ruido", 6: "lo que suma cada escalon de ruido", 8: "cuadros por escalon de ruido"}
MANDO = {0: "la fila de la tecla", 1: "su bit"}
FICHA = {"juego": HOMBRE, "final": VOZ}
OTROS = {n: ("ix", VOZ) for n in ("toca_la_musica", "una_voz", "lee_la_partitura", "es_una_nota", "empieza_la_nota", "deja_la_partitura", "sigue_la_nota", "paso_de_volumen", "paso_de_tono", "saca_la_voz", "arranca_el_volumen", "arranca_el_tono", "orden_volumen", "orden_duracion", "orden_mezcla", "orden_fin", "orden_silencio", "orden_desde_el_principio", "orden_ligadura", "orden_dan_vueltas", "orden_instrumento")}
OTROS.update({n: ("ix", MANDO) for n in ("lee_esas_teclas", "una_tecla")})
OTROS.update({n: ("ix", GRUPO) for n in ("pinta_el_coche", "sube_al_techo", "sube_al_pescante", "tumbado_en_el_techo", "altura_con_bote", "llega_a_la_posta", "coche_parado", "el_coche_se_rompe", "paso_del_coche_roto")})
OTROS.update({n: ("ix", BALA) for n in ("mueve_las_balas", "sigue_en_la_ventana", "balas_contra_todos", "bala_contra_hombre")})
OTROS.update({n: ("ix", BACHE) for n in ("pon_un_bache", "baches_de_detras", "baches_de_delante", "coche_contra_baches")})
OTROS.update({n: ("ix", BANDIDO) for n in ("pon_un_bandido", "bandido_de_a_pie", "dispara_el_bandido")})
OTROS.update({n: ("ix", JINETE) for n in ("pon_un_jinete", "jinete_1", "jinete_1_delante", "pon_otro_jinete", "jinete_2", "jinete_2_delante", "dispara_el_jinete", "aparta_al_jinete", "jinete_muerto")})
OTROS.update({n: ("ix", CAIDO) for n in ("pinta_al_que_cae", "matan_a_uno", "paso_de_la_caida", "paso_del_relevo")})
TAMBIEN = {"paso_de_volumen": ("iy", VOZ), "paso_de_tono": ("iy", VOZ), "envolvente_del_ruido": ("iy", RUIDO), "arranca_el_ruido": ("iy", RUIDO), "orden_instrumento_de_ruido": ("iy", RUIDO), "pinta_el_coche": ("iy", GRUPO), "lleva_el_coche": ("iy", GRUPO), "paso_del_cambio": ("iy", GRUPO), "baches_de_detras": ("iy", GRUPO), "baches_de_delante": ("iy", GRUPO), "bandido_de_a_pie": ("iy", GRUPO), "jinete_1": ("iy", GRUPO), "jinete_1_delante": ("iy", GRUPO),
           "jinete_2": ("iy", GRUPO), "jinete_2_delante": ("iy", GRUPO), "coche_contra_baches": ("iy", GRUPO), "aparta_al_jinete": ("iy", GRUPO), "el_coche_se_rompe": ("iy", GRUPO), "paso_del_coche_roto": ("iy", ROTO), "dispara_el_bandido": ("iy", BALA), "dispara_el_jinete": ("iy", BALA), "dispara": ("iy", BALA),
           "jinete_muerto": ("iy", CAIDO), "sale_el_relevo": ("iy", CAIDO)}


def saltados(m):
    """[(desde, hasta, registro, campos)] de los nombres de src/<m>.mano"""
    with open(os.path.join(S, m + ".mano"), encoding="utf-8") as f:
        L = sorted((int(p[1], 16), p[2]) for p in (x.split(" ", 3) for x in f if x[:2] == "L "))
    out = []
    for (a, n), (b, _n) in zip(L, L[1:] + [(0xFFFF, "")]):
        out += [(a, b) + q[n] for q in (OTROS, TAMBIEN) if n in q]
    return out


SALTADOS = {m: saltados(m) for m in PARTES}
BITS = {}
BITS_CANAL = {}
BIOS = {0x0C: "RDSLT: lee un byte de otra ranura", 0x14: "WRSLT: escribe un byte en otra ranura", 0x1C: "CALSLT: llama a otra ranura", 0x41: "DISSCR: apaga la pantalla", 0x44: "ENASCR: enciende la pantalla",
        0x5C: "LDIRVM: de la memoria a la VRAM", 0x5F: "CHGMOD: cambia de pantalla", 0x62: "CHGCLR: cambia los colores", 0xD5: "GTSTCK: la palanca", 0xD8: "GTTRIG: el disparo",
        0xE1: "TAPION: arranca la cinta y busca la cabecera", 0xE4: "TAPIN: lee un byte de la cinta"}
PUERTO = {0x98: "a la VRAM", 0x99: "al VDP", 0xA0: "elige el registro del PSG", 0xA1: "su valor", 0xA8: "las ranuras de las cuatro paginas", 0xFE: "que RAM se ve en 0x8000"}


def corta(t):
    t = re.split(r"[.:;(]", t)[0].strip()
    return t[0].lower() + t[1:] if t[1:2].islower() else t


class Modulo:
    def __init__(self, m):
        self.m, self.org = m, ORG[m]
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t, self.ins = Tracer(self.raw, self.org), []
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                self.ins.append(a)
                a += self.t.ilen(a)
        self.k = {a: i for i, a in enumerate(self.ins)}
        self.ent = set(self.tr["entries"])

    def b(self, a, i=0):
        a += i - self.org
        return self.raw[a] if 0 <= a < len(self.raw) else 0

    def w(self, a, i=0):
        return self.b(a, i) | self.b(a, i + 1) << 8

    def tramo(self, a):
        """Las instrucciones seguidas desde a hasta la siguiente entrada o doce, como las ensenia work/v.py."""
        i, out = self.k[a], []
        while i < len(self.ins) and (not out or self.ins[i] not in self.ent and self.ins[i] == out[-1] + self.t.ilen(out[-1])):
            out.append(self.ins[i])
            i += 1
        return out


def lee(n):
    with open(os.path.join(S, n), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln[0] in "C=":
            _c, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, t))
            for i, c in enumerate(t.split("|") if ln[0] == "=" else [t]):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        else:
            resto.append(ln)
    return resto, com


def propios(mod):
    """Direcciones que caen dentro de una instruccion y que el programa escribe: el operando que se cambia sobre la marcha."""
    d, dentro = {}, {}
    for a in mod.ins:
        for i in range(mod.t.ilen(a)):
            dentro[a + i] = a
    for a in mod.ins:
        op, op2 = mod.b(a), mod.b(a, 1)
        w = mod.w(a, 1) if op in (0x32, 0x22) else mod.w(a, 2) if op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73) or op in (0xDD, 0xFD) and op2 == 0x22 else None
        if w in dentro:
            d.setdefault(w, dentro[w])
    return d


FLAG = {0: "si no", 1: "si si", 2: "si no llega", 3: "si pasa", 4: "", 5: "", 6: "si es positivo", 7: "si es negativo"}


def automatico(mod, rut, va, datos):
    out, prop = {}, propios(mod)
    suyo = {}
    for x, a in prop.items():
        suyo.setdefault(a, x)

    for i, a in enumerate(mod.ins):
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        w = mod.w(a, 1) if n == 3 and op not in (0xDD, 0xFD) else (mod.w(a, 2) if n == 4 and (op == 0xED or op2 in (0x21, 0x22, 0x2A)) else None)
        if w is not None and w < 0x0103 and op in (0x01, 0x11, 0x21) and mod.m in PARTES:
            w = None                                          # es un numero, no una direccion
        seq = bytes(mod.raw[a - mod.org:a - mod.org + 8])
        if c:
            pass
        elif op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4):
            c = BIOS.get(w) if w < 0x200 and w in BIOS else rut.get(w)
            if c and (op & 0xC7) == 0xC2:
                c = "%s: %s" % (["no", "si", "no", "si"][op >> 3 & 3] if op < 0xE0 else "salta", c)
        elif op in (0x18, 0x20, 0x28, 0x30, 0x38):
            c = rut.get(a + 2 + (op2 ^ 0x80) - 0x80)
            if c and op != 0x18:
                c = "%s: %s" % ({0x20: "no", 0x28: "si", 0x30: "no", 0x38: "si"}[op], c)
        elif w is not None:
            guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73)) or op2 == 0x22 and op in (0xDD, 0xFD)
            if w in va:
                c = ("guarda " if guarda else "") + va[w]
            elif guarda and w in prop:
                c = "lo escribe dentro de la instruccion de 0x%04X" % prop[w]
            elif a in suyo:
                c = "el numero lo pone el programa sobre la marcha"
            elif w in datos and (op != 0x01):
                c = datos[w]
            elif w in rut and op != 0x01:
                c = "la rutina: " + rut[w]
        elif op in (0xDD, 0xFD) and op2 in (0x26, 0x2E):          # ld ixh, ld iyh: las vueltas que va a dar
            c = "%d lineas" % mod.b(a, 2)
        elif op in (0xDD, 0xFD) and op2 in (0x25, 0x2D):
            c = "una linea menos"
        elif op in (0xDD, 0xFD) and n >= 3:
            r, d = "ix" if op == 0xDD else "iy", mod.b(a, 2)
            d -= 256 * (d > 127)
            t = next((t for x, y, q, t in SALTADOS[mod.m] if x <= a < y and q == r and (n < 4 or op2 == 0xCB or op2 == 0x36)), FICHA[mod.m]) if mod.m in PARTES else {}
            c = t.get(d)
            if op2 == 0xCB and c:
                q = mod.b(a, 3)
                bit, que = q >> 3 & 7, q >> 6
                nom = BITS.get(mod.m, {}).get(d, {}).get(bit) if t in FICHA.values() else BITS_CANAL.get(bit) if t is CANAL and d == 0 else None
                c = ({1: "%s?", 2: "quita la marca: %s", 3: "pone la marca: %s"}.get(que, "%s") % nom) if nom else {1: "mira el bit %d: %s", 2: "quita el bit %d: %s", 3: "pone el bit %d: %s"}.get(que, "%d %s") % (bit, c)
            elif c and op2 == 0x36:
                q = mod.b(a, 3)
                c = "%s, a cero" % c if q == 0 else "%s: %s" % (c, "0x%02X" % q if q > 9 else q)
            elif c and 0x70 <= op2 < 0x78:
                c = "guarda " + c
            elif c and op2 in (0x34, 0x35):
                c = "%s, uno %s" % (c, "mas" if op2 == 0x34 else "menos")
        elif op in (0xD3, 0xDB):
            c = PUERTO.get(op2)
        elif n == 2 and a in suyo:
            c = "el numero lo pone el programa sobre la marcha"
        # giros que se repiten por todo el juego
        elif seq[:5] == b"\x85\x6f\x8c\x95\x67":
            c = "HL + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "HL + A"
        elif seq[:5] == b"\x83\x5f\x8a\x93\x57":
            c = "DE + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "DE + A"
        elif seq[:2] in (b"\x78\xb1", b"\x7a\xb3", b"\x7c\xb5", b"\x7b\xb2"):
            c = out[mod.ins[i + 1]] = "a cero?"
        elif op == 0xD9:
            c = "los otros registros"
        elif op == 0x08:
            c = "los otros A y banderas"
        elif op == 0xC9:
            c = "vuelve"
        elif op == 0xF3:
            c = "sin interrupciones"
        elif op == 0xFB:
            c = "con interrupciones"
        elif op in (0xC5, 0xD5, 0xE5, 0xF5) or op in (0xDD, 0xFD) and op2 == 0xE5:
            c = "lo aparta"
        elif op in (0xC1, 0xD1, 0xE1, 0xF1) or op in (0xDD, 0xFD) and op2 == 0xE1:
            c = "lo recupera"
        elif op == 0xAF:
            c = "cero"
        elif op == 0xA7:
            c = "es cero?"
        elif op == 0xE3 and seq[1] == 0xE3 or op == 0xE3 and out.get(mod.ins[i - 1]) == "espera al VDP":
            c = "espera al VDP"
        elif op == 0x10:
            c = "y asi hasta acabar"
        elif seq[:2] == b"\xed\xb0":
            c = "lo copia"
        elif seq[:2] == b"\xdd\x23" or seq[:2] == b"\xfd\x23":
            c = "el siguiente"
        elif op == 0x23:
            c = "avanza en la tabla"
        elif op in (0x5E, 0x4E, 0x66) and mod.b(a, 1) == 0x23 and mod.b(a, 2) in (0x56, 0x46):
            c = "de la tabla, byte bajo"
        elif op in (0x56, 0x46) and mod.b(a, -1) == 0x23 and mod.b(a, -2) in (0x5E, 0x4E):
            c = "de la tabla, byte alto"
        elif seq[:2] in (b"\xdd\x09", b"\xdd\x19", b"\xfd\x09", b"\xfd\x19"):
            c = "la ficha siguiente"
        elif op in (0x0B, 0x1B) and seq[1:3] in (b"\x78\xb1", b"\x7a\xb3", b"\x7b\xb2"):
            c = "uno menos"
        elif (op & 0xC7) == 0xC0:
            c = "si no es, vuelve" if op == 0xC0 else "si es, vuelve" if op == 0xC8 else "si no llega, vuelve" if op == 0xD8 else "si pasa, vuelve"
        elif op == 0x37:
            c = "acarreo: asi avisa a quien llama"
        elif op == 0x3F:
            c = "al reves"
        elif op == 0xEB:
            c = "cambia DE por HL"
        elif op in (0x87, 0x0F, 0x07, 0x29) or op == 0xCB and op2 in (0x3C, 0x3D, 0x39, 0x3F, 0x23, 0x25):
            k, x, d = 1, a + n, bytes(mod.raw[a - mod.org:a - mod.org + n])
            while bytes(mod.raw[x - mod.org:x - mod.org + n]) == d:
                k, x = k + 1, x + n
            v = a
            while bytes(mod.raw[v - n - mod.org:v - mod.org]) == d and v - n in mod.k:
                k, v = k + 1, v - n
            c = "%s %d" % ("x" if op in (0x87, 0x29) or op2 in (0x23, 0x25) and op == 0xCB else "entre", 2 ** k)
            if op == 0x07:
                c = "los bits altos, abajo"
            if op == 0x0F and k == 2:
                c = "los bits bajos, arriba"
        elif op in (0x06, 0x0E, 0x16) and a not in suyo:
            x, p = a + n, 0
            while p < 60 and x in mod.k and op == 0x06:
                if mod.b(x) == 0x10 and x + 2 + mod.b(x, 1) - 256 >= a:
                    c = "%d vueltas" % op2
                    break
                p, x = p + 1, x + mod.t.ilen(x)
        elif op == 0xFE and op2 == 0xFF:
            c = "0xFF: se acaba la lista"
        elif op == 0x12:
            c = "lo escribe en DE"
        elif op == 0x77:
            c = "lo escribe en HL"
        elif op == 0x7E:
            c = "lo lee de HL"
        elif op == 0x1A:
            c = "lo lee de DE"
        elif op == 0x13:
            c = "avanza el destino"
        if c and a not in out:
            out[a] = c
    return out


def etiquetas(mod, lineas):
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n = set(con.values()), [], None, 0
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in mod.ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def rutinas(mod, L):
    r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
    out, base = {a: t or n for a, (n, t) in r.items()}, None
    for a in mod.ins:
        if a in r:
            base = r[a][0]
        elif a in mod.ent and base:
            out[a] = "sigue en " + base
    return out


def hereda(mod, otro, todo):
    """Comentarios de otro modulo para los tramos de ocho instrucciones o mas que son iguales, aunque esten en otra direccion."""
    def forma(m, a):
        op, n = m.b(a), m.t.ilen(a)
        return (op, n) if n == 3 and op not in (0xDD, 0xFD) else tuple(m.raw[a - m.org:a - m.org + n])
    A, B = [forma(otro, a) for a in otro.ins], [forma(mod, a) for a in mod.ins]
    idx, out = {}, {}
    for i in range(len(A) - 8):
        idx.setdefault(tuple(A[i:i + 8]), i)
    i = 0
    while i < len(B) - 8:
        j = idx.get(tuple(B[i:i + 8]))
        if j is None:
            i += 1
            continue
        while i < len(B) and j < len(A) and A[j] == B[i]:
            if otro.ins[j] in todo:
                out[mod.ins[i]] = todo[otro.ins[j]]
            i, j = i + 1, j + 1
    return out


def endereza(mod, todo, com):
    """Tras un bit que se pregunta, el salto con Z es el "no" y el salto con NZ es el "si"."""
    for i, a in enumerate(mod.ins[:-1]):
        op, op2 = mod.b(a), mod.b(a, 1)
        x = op2 if op == 0xCB else mod.b(a, 3) if op in (0xDD, 0xFD) and op2 == 0xCB else 0
        if x >> 6 != 1 or not todo.get(a, "").endswith("?"):
            continue
        for b in mod.ins[i + 1:i + 3]:
            o = mod.b(b)
            if o not in (0x20, 0x28, 0xC2, 0xCA, 0xC0, 0xC8, 0xC4, 0xCC):
                break
            bien = "no" if o in (0x28, 0xCA, 0xC8, 0xCC) else "si"
            t = todo.get(b, "")
            if b not in com and re.match(r"(si|no): ", t):
                todo[b] = bien + t[2:]


def procesa():
    fuera = {}                                                # lo que un modulo llama de otro: las fases, al programa, y el programa, a las fases
    for x in []:
        q = x.split(" ", 3)
        if q[0] == "L":
            fuera[int(q[1], 16)] = (corta(q[3]) if len(q) > 3 else "") or q[2]
    en_la_fase = {}
    for m in ():
        for x in lee(m + ".mano"):
            q = x.split(" ", 3)
            if q[0] == "L":
                en_la_fase[int(q[1], 16)] = (corta(q[3]) if len(q) > 3 else "") or q[2]
    va, hecho = {m: {int(x[:4], 16): x[5:] for x in lee("variables_%s.txt" % m)} for m in PARTES}, {}
    for m in ORG:
        mod = Modulo(m)
        fuente = m + ".mano"
        L, com = reparte(lee(fuente), mod, m) if os.path.exists(os.path.join(S, fuente)) else ([], {})
        dat = {int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"}
        ajeno = fuera if m in PARTES else {}
        todo = automatico(mod, ajeno | rutinas(mod, L), va.get(m, {}), dat)
        hecho[m] = [mod, L, com, todo]
    for m, de in COPIA.items():
        t = dict(hecho[de][3])
        t.update(hecho[de][2])
        h = hereda(hecho[m][0], hecho[de][0], t)
        h.update({x: c for x, c in hecho[m][3].items() if x not in h or not generico(c)})
        hecho[m][3] = h
    for m in hecho:
        mod, L, com, todo = hecho[m]
        todo.update(com)
        r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
        fijos = {a: d for a, (_n, d) in r.items()}
        fijos.update({int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"})
        fijos.update(va.get(m, {}))
        for _ in range(2):                                    # la segunda vuelta aprovecha lo que ha dicho la primera
            todo.update(Contexto(mod, {a: n for a, (n, _d) in r.items()}, {a: d for a, (_n, d) in r.items()}, todo, com, fijos).pasa())
        if m in PARTES:
            valores.usa("valores_%s.json" % m)
            for _ in range(2):
                for a, c in Valores(mod, {a: n for a, (n, _d) in r.items()}, todo, fijos, set(FICHA[m].values())).pasa().items():
                    if a not in todo or generico(todo[a]):
                        todo[a] = c
        endereza(mod, todo, com)
    return hecho


def main():
    h = procesa()
    if len(sys.argv) == 3:
        mod, L, com, todo = h[sys.argv[1]]
        a, b = (int(x, 16) for x in sys.argv[2].split("-"))
        print([hex(x) for x in mod.ins if a <= x < b and x not in todo])
        return
    for m, (mod, L, com, todo) in h.items():
        if "--faltan" in sys.argv:
            print(m, len(mod.ins), "instrucciones,", len(todo), "comentadas, %.1f %%" % (100 * len(todo) / max(1, len(mod.ins))))
        L = L + ["C 0x%04x %s" % x for x in sorted(todo.items())] + etiquetas(mod, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/%s.mano. No se edita.\n" % m + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
