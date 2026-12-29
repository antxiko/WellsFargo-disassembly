#!/usr/bin/env python3
"""Tercera pasada de tools/anota.py: sigue que lleva cada registro y con eso comenta lo que aun no dice nada.

Va instruccion a instruccion por cada tramo seguido: una carga le da significado al registro, una copia lo pasa a otro, y las comparaciones,
los bits y las sumas se cuentan con ese significado. Un numero que se carga para una rutina se explica con lo que esa rutina espera en ese registro.
Lo escrito a mano no se toca.
"""
import json
import os

from contexto import generico

R8 = "BCDEHL.A"
AQUI = os.path.dirname(os.path.abspath(__file__))
T, ENUM, BIT, CLASE, CAMPO, PARAM = {}, {}, {}, {}, {}, {}


def usa(fichero):
    """Lee src/<fichero>: lo que significan los numeros de esa parte."""
    with open(os.path.join(AQUI, "..", "src", fichero), encoding="utf-8") as f:
        T.clear()
        T.update(json.load(f))
    for d, k in ((CLASE, "clase"), (CAMPO, "campo"), (PARAM, "param")):
        d.clear()
        d.update({int(x, 16): y for x, y in T[k].items()})
    ENUM.clear()
    ENUM.update({k: {int(x, 16): y for x, y in v.items()} for k, v in T["enum"].items()})
    BIT.clear()
    BIT.update({k: {int(x): y for x, y in v.items()} for k, v in T["bits"].items()})


def corto(t, n=50):
    t = t or ""
    for s in ("?",):
        t = t.rstrip(s)
    if len(t) > n:
        for s in (": ", "; ", ", "):
            t = t.split(s)[0]
    return t if len(t) <= n else t[:n].rsplit(" ", 1)[0]


def num(n, w=2):
    return "%d" % n if n < 10 else "0x%0*X" % (w, n)


class Valores:
    def __init__(self, mod, nombres, todo, fijos, campos):
        self.mod, self.nom, self.todo, self.fijos, self.campos = mod, nombres, todo, fijos, campos

    def usa(self, i, r):
        """Para que se carga el registro r: lo que espera de el la primera rutina que se llame."""
        for k, a in enumerate(self.mod.ins[i + 1:i + 16]):
            o, o2 = self.mod.b(a), self.mod.b(a, 1)
            if o in (0xCD, 0xC3) or o & 0xC7 == 0xC4 or o in (0x18,):
                w = self.mod.w(a, 1) if o != 0x18 else a + 2 + (o2 ^ 0x80) - 0x80
                if r in PARAM.get(w, {}):
                    return PARAM[w][r], w
                if o in (0xC3, 0x18) or w not in PARAM or r not in "BCDEHL":
                    if o == 0xCD and w in PARAM:
                        continue
                    return None, None
                continue
            if o == 0xC9:
                return None, None
            if len(r) == 1:
                x = R8.index(r)
                if o & 0xC7 == 0x06 and o >> 3 == x or 0x40 <= o < 0x80 and o >> 3 & 7 == x:
                    return None, None
            elif o in ({"BC": (0x01, 0xC1), "DE": (0x11, 0xD1), "HL": (0x21, 0x2A, 0xE1)}[r]):
                return None, None
        return None, None

    def pasa(self):
        mod, out = self.mod, {}
        foto = {}                                             # con que se llega a cada salto
        v = {}                                                # registro o pareja: (que lleva, clase)

        def quita(*rs):
            for r in rs:
                v.pop(r, None)
                for p in ("BC", "DE", "HL"):
                    if r in p:
                        v.pop(p, None)
                if len(r) == 2:
                    v.pop(r[0], None), v.pop(r[1], None)

        def pon(r, d, k=None):
            quita(r)
            if d:
                v[r] = (corto(d), k)

        def dame(r):
            if r == ".":
                x = v.get("HL")
                return ("" if not x else x[0] if x[1] is None or not x[1].startswith("*") else x[0], x[1][1:] if x and x[1] and x[1].startswith("*") else None) if x else ("", None)
            if r in v:
                return v[r]
            for p in ("BC", "DE", "HL"):
                if r in p and p in v:
                    return (v[p][0] + (", byte alto" if r == p[0] else ", byte bajo"), None)
            return ("", None)

        def di(a, t):
            if t and (not self.todo.get(a) or generico(self.todo[a])) and not generico(t):
                out[a] = t

        def cual(k, n):
            return ENUM.get(k or "", {}).get(n)
        ins = mod.ins
        for i, a in enumerate(ins):
            o, n = mod.b(a), mod.t.ilen(a)
            o2 = mod.b(a, 1) if n > 1 else 0
            t = self.todo.get(a, "")
            if a in mod.ent:
                antes = mod.b(ins[i - 1]) if i else 0xC9
                if a in self.nom or antes in (0xC9, 0xC3, 0x18):
                    v = dict(foto.get(a, {}))
            if o in (0x18, 0x20, 0x28, 0x30, 0x38, 0xC3) or o & 0xC7 == 0xC2:
                foto.setdefault(mod.w(a, 1) if n == 3 else a + 2 + (o2 ^ 0x80) - 0x80, dict(v))
            seg = ins[i + 1] if i + 1 < len(ins) else a
            # --- cargas
            if o in (0x3A,):
                w = mod.w(a, 1)
                pon("A", self.fijos.get(w) or t, CLASE.get(w))
            elif o == 0x21 or o == 0x11 or o == 0x01:
                w, r = mod.w(a, 1), {0x21: "HL", 0x11: "DE", 0x01: "BC"}[o]
                f = self.fijos.get(w) if w >= 0x1000 else None
                pon(r, f or t, "*" + CLASE[w] if w in CLASE else None)
                if not f and not t:
                    d, q = self.usa(i, r)
                    if not d and r != "HL" or not d and r == "HL":
                        hi, x1, q1 = r[0], *self.usa(i, r[0])
                        lo, x2, q2 = r[1], *self.usa(i, r[1])
                        x = [(y, z) for y, z in ((x1, w >> 8), (x2, w & 255)) if y]
                        if x:
                            d = ", ".join("%s %d" % (y, z) for y, z in x)
                            di(a, d)
                            pon(r, "")
                            continue
                    if d:
                        di(a, "%s: %s" % (d, num(w, 4)))
                    else:
                        # lo que se haga despues con el numero
                        for b in ins[i + 1:i + 7]:
                            x = mod.b(b)
                            if x == 0xED and mod.b(b, 1) in (0xB0, 0xB8) and r == "BC":
                                di(a, "%d bytes" % w)
                                break
                            if x in ({"DE": 0x19, "BC": 0x09}.get(r, -1), ) or x in (0xDD, 0xFD) and mod.b(b, 1) == {"DE": 0x19, "BC": 0x09}.get(r, -1):
                                k = None
                                di(a, k or ("%d: para sumarlo" % w if w < 0x8000 else "%d menos, al sumarlo" % (0x10000 - w)))
                                break
                            if x == 0xED and mod.b(b, 1) == {"DE": 0x52, "BC": 0x42}.get(r, -1):
                                di(a, "%d: para restarlo" % w)
                                break
                            if x == 0x09 and r == "HL" or x == 0x19 and r == "HL":
                                di(a, "%s: a lo que se suma" % num(w, 4))
                                break
                            if x in (0xCD, 0xC3, 0xC9):
                                break
                    pon(r, self.todo.get(a) or out.get(a, ""))
            elif o == 0x2A:
                w = mod.w(a, 1)
                pon("HL", self.fijos.get(w) or t)
            elif o == 0xED and o2 in (0x4B, 0x5B):
                pon({0x4B: "BC", 0x5B: "DE"}[o2], self.fijos.get(mod.w(a, 2)) or t)
            elif o & 0xC7 == 0x06 and o != 0x36:
                r = R8[o >> 3]
                d, q = self.usa(i, r)
                if d:
                    di(a, "%s: %s" % (d, num(o2)) if ENUM.get(d) is None else "%s: %s" % (d, ENUM[d].get(o2, num(o2))))
                elif not t:
                    for b in ins[i + 1:i + 8]:
                        x = mod.b(b)
                        if 0x70 <= x < 0x78 and x & 7 == o >> 3 or x == 0x32 and r == "A" or x in (0xDD, 0xFD) and 0x70 <= mod.b(b, 1) < 0x78 and mod.b(b, 1) & 7 == o >> 3:
                            q = self.todo.get(b, "")
                            if q:
                                q = q[7:] if q.startswith("guarda ") else q
                                q = "guardarlo" + q[8:] if q.startswith("lo guarda") else q
                                di(a, "%s, para %s" % (num(o2), corto(q)))
                            break
                        if x == 0x10 and r == "B":
                            di(a, "%d vueltas" % (o2 or 256))
                            break
                        if r == "B" and x == 0x09 and o2 == 0:
                            di(a, "B a cero: solo cuenta C")
                            break
                        if r == "D" and x == 0x19 and o2 == 0:
                            di(a, "D a cero: solo cuenta E")
                            break
                        if r == "D" and x in (0xDD, 0xFD) and mod.b(b, 1) == 0x19 and o2 == 0:
                            di(a, "D a cero: solo cuenta E")
                            break
                        if r == "H" and x == 0x29 and o2 == 0:
                            di(a, "H a cero, para multiplicar solo L")
                            break
                        if r == "A" and 0xB8 <= x < 0xC0:
                            y, k = dame(R8[x & 7])
                            if y:
                                e = cual(k, o2)
                                di(a, "%s, a comparar con %s" % (e or num(o2), y))
                            break
                        if r == "A" and 0x90 <= x < 0x98:
                            y, k = dame(R8[x & 7])
                            di(a, "%s menos %s" % (num(o2), y or R8[x & 7]))
                            break
                        if x in (0xCD, 0xC3, 0xC9, 0x18):
                            break
                pon(r, self.todo.get(a) or out.get(a, ""))
            elif 0x40 <= o < 0x80 and o != 0x76:
                d, s = R8[o >> 3 & 7], R8[o & 7]
                x, k = dame(s)
                if d != ".":
                    if not t and x:
                        di(a, "%s, a %s" % (corto(x), d) if s != "." else "lee %s" % corto(x) if d == "A" else "%s, de %s" % (d, corto(x)))
                    elif not t:
                        p, q = self.usa(i, d)
                        if p:
                            di(a, "%s para %s" % (p, self.nom.get(q, "la rutina")))
                    pon(d, x or (self.usa(i, d)[0] if not t else ""), k)
                elif not t:
                    y = dame("HL")[0]
                    if x or y:
                        di(a, "guarda %s%s" % (corto(x) or s, " en " + corto(y, 40) if y else ""))
            elif o == 0x36:
                y, k = dame("HL")
                di(a, "%s, en %s" % (cual((k or "")[1:], o2) or num(o2), y) if y else "")
            elif o == 0xEB:
                h, d = v.get("HL"), v.get("DE")
                quita("HL", "DE")
                if h:
                    v["DE"] = h
                if d:
                    v["HL"] = d
            # --- cuentas
            elif 0x80 <= o < 0xC0:
                s = R8[o & 7]
                x, k = dame(s)
                y, kk = dame("A")
                q = o >> 3 & 7
                if o == 0xAF or o == 0xA7:
                    pon("A", "")
                elif o == 0xB7:
                    b = mod.b(seg)
                    if b == 0xED and mod.b(seg, 1) & 0xCF in (0x42, 0x4A):
                        di(a, "sin acarreo, para restar bien")
                    elif b == 0xC9:
                        di(a, "sin acarreo; Z si A es cero")
                    elif b == 0xCB:
                        di(a, "sin acarreo: entra un cero en el bit 0")
                    elif y:
                        di(a, "%s: es cero?" % corto(y))
                    elif b == 0xE1 or b == 0xC8:
                        di(a, "A es cero?")
                    elif b in (0x28, 0x20, 0xCA, 0xC2, 0xC0):
                        di(a, "A es cero?")
                    else:
                        di(a, "sin acarreo")
                elif q == 7:
                    e = None
                    di(a, "%s, contra %s" % (corto(y, 40) or "A", corto(x, 40) or s) if x or y else "")
                elif q in (4, 6, 5):
                    z = {4: "solo lo comun con", 6: "junto con", 5: "comparado, bit a bit, con"}[q]
                    di(a, "%s, %s %s" % (corto(y, 36) or "A", z, corto(x, 36) or s) if x or y else "")
                    pon("A", y, kk)
                else:
                    z = "+" if q < 2 else "-"
                    di(a, "%s %s %s" % (corto(y, 40) or "A", z, corto(x, 40) or s) if x or y else "")
                    pon("A", (corto(y, 30) + " " + z + " " + corto(x, 30)) if x and y else "")
            elif o & 0xC7 == 0xC6:
                y, k = dame("A")
                q = o >> 3 & 7
                if q == 7:
                    e = cual(k, o2)
                    if e:
                        di(a, "%s: %s?" % (corto(y, 40), e))
                    elif y:
                        di(a, "%s: %s?" % (corto(y), num(o2)))
                    else:
                        di(a, "%s?" % num(o2))
                else:
                    z = {0: "%s + %s", 1: "%s + %s, con el acarreo", 2: "%s - %s", 3: "%s - %s, con el acarreo", 4: "%s: solo los bits de %s", 5: "%s, con los bits de %s del reves", 6: "%s, con los bits de %s puestos"}[q]
                    di(a, z % (corto(y) or "A", num(o2)))
                    if q in (4, 5, 6):
                        pon("A", y, k)
                    else:
                        pon("A", y)
            elif o & 0xC7 in (0x04, 0x05):
                r = R8[o >> 3]
                x, k = dame(r)
                m = "+ 1" if o & 1 == 0 else "- 1"
                if x:
                    di(a, "%s %s" % (corto(x), m))
                elif r != ".":
                    p, q = self.usa(i, r)
                    if p:
                        di(a, "%s: %s" % (p, "una mas" if o & 1 == 0 else "una menos"))
            elif o in (0x09, 0x19, 0x29, 0x39):
                r = {0x09: "BC", 0x19: "DE"}.get(o)
                if o == 0x29 and generico(t or "x 2"):
                    k = 1
                    while mod.b(a + k) == 0x29:
                        k += 1
                    di(a, "%s x 2%s" % (corto(dame("HL")[0], 40) or "HL", ", y quedan %d" % (k - 1) if k > 1 else ", y ya esta"))
                if r:
                    x, y = dame("HL")[0], dame(r)[0]
                    di(a, "%s + %s" % (corto(x, 40) or "HL", corto(y, 40) or r) if x or y else "HL + %s" % r)
                    pon("HL", x or y)
            elif o in (0x2B, 0x1B, 0x0B, 0x03):
                r = {0x2B: "HL", 0x1B: "DE", 0x0B: "BC", 0x03: "BC"}[o]
                x = dame(r)[0]
                di(a, "%s, %s" % (r, "al byte de antes" if o != 0x03 else "uno mas") + (" de " + corto(x) if x else ""))
            elif o == 0xCB:
                r, x, b = R8[o2 & 7], o2 >> 6, o2 >> 3 & 7
                y, k = dame(r)
                if x:
                    e = BIT.get(k or "", {}).get(b)
                    if x == 1:
                        di(a, "%s?" % e if e else "bit %d de %s?" % (b, corto(y) or ("lo que hay en HL" if r == "." else r)))
                    else:
                        di(a, "%s: %s" % ("pone" if x == 3 else "quita", e) if e else "%s el bit %d de %s" % ("pone" if x == 3 else "quita", b, corto(y) or ("lo que hay en HL" if r == "." else r)))
                else:
                    z = {0: "gira a la izquierda", 1: "gira a la derecha", 2: "a la izquierda, con el acarreo", 3: "a la derecha, con el acarreo", 4: "x 2", 5: "entre 2, con signo", 7: "entre 2"}[b]
                    di(a, "%s: %s" % (corto(y) or r, z))
            elif o in (0x07, 0x0F, 0x17, 0x1F):
                y = dame("A")[0]
                di(a, "%s: %s" % (corto(y) or "A", {0x07: "gira a la izquierda", 0x0F: "gira a la derecha", 0x17: "a la izquierda, con el acarreo", 0x1F: "a la derecha: el bit 0 sale al acarreo"}[o]))
            elif o == 0xDB:
                quita("A")
            elif o == 0xED:
                if o2 in (0x57, 0x5F):                        # ld a,i y ld a,r
                    di(a, "un numero al azar: el registro R")
                    pon("A", "un numero al azar")
                elif o2 == 0x44:
                    y = dame("A")[0]
                    di(a, "%s, con el signo cambiado" % (corto(y) or "A"))
                elif o2 & 0xCF in (0x42, 0x4A):
                    r = {0x40: "BC", 0x50: "DE", 0x60: "HL"}[o2 & 0xF0]
                    x, y = dame("HL")[0], dame(r)[0]
                    di(a, "%s %s %s" % (corto(x, 40) or "HL", "-" if o2 & 8 == 0 else "+", corto(y, 40) or r))
                elif o2 == 0xA0:
                    x, y = dame("HL")[0], dame("DE")[0]
                    di(a, "copia un byte%s%s" % (" de " + corto(x, 36) if x else "", " a " + corto(y, 36) if y else ""))
                elif o2 in (0xB0, 0xB8):
                    quita("BC", "DE", "HL")
            elif o in (0xDD, 0xFD):
                r = "IX" if o == 0xDD else "IY"
                if o2 & 0xC7 == 0x46 and o2 != 0x76:
                    c = mod.b(a, 2)
                    pon(R8[o2 >> 3 & 7], t, CAMPO.get(c) if t in self.campos else None)
                elif o2 == 0x21:
                    w = mod.w(a, 2)
                    if w < 0x200 and not t:
                        di(a, T["bios"].get("%x" % w, ""))
                elif o2 == 0x2B:
                    di(a, "%s, al byte de antes" % r)
            elif o in (0xC1, 0xD1, 0xE1, 0xF1):
                quita({0xC1: "BC", 0xD1: "DE", 0xE1: "HL", 0xF1: "A"}[o])
            elif o in (0xCD,) or o & 0xC7 == 0xC4:
                w = mod.w(a, 1)
                g = T["deja"].get("%04x" % w)
                if True:
                    v = {k: x for k, x in v.items() if k == "A'"}
                if g:
                    for r, d in g.items():
                        pon(r, *d) if isinstance(d, list) else pon(r, d)
            elif o in (0xC9, 0xC3, 0x18):
                v = {}
            elif o == 0x08:
                x, y = v.pop("A", None), v.pop("A'", None)
                if x:
                    v["A'"] = x
                if y:
                    v["A"] = y
            elif o == 0x10:
                quita("B")
            elif o == 0xE9:
                di(a, "salta a %s" % (corto(dame("HL")[0]) or "donde diga HL"))
        # escribir una direccion en el puerto del VDP: siempre la misma cuenta
        for i, a in enumerate(ins[:-8]):
            if mod.b(a) == 0xD3 and mod.b(a, 1) == 0x99:
                p = ins[i - 1]
                if mod.b(p) == 0x7B:
                    out[p] = "la direccion de la VRAM, byte bajo" if not self.todo.get(p) or p in out else self.todo[p]
                for q in ins[i + 1:i + 5]:
                    b, b2 = mod.b(q), mod.b(q, 1)
                    d = None
                    if b == 0xD3:
                        break
                    if b == 0x7A:
                        d = "la direccion de la VRAM, byte alto"
                    elif b == 0xCB and b2 == 0xEF:
                        d = "+ 0x2000: la tabla de colores"
                    elif b == 0xE6 and b2 == 0x3F:
                        d = "solo 14 bits de direccion"
                    elif b == 0xF6 and b2 == 0x40:
                        d = "bit 6: es para escribir"
                    if d and (not self.todo.get(q)):
                        out[q] = d
        return {a: c.replace(" de el ", " del ").replace(" a el ", " al ") for a, c in out.items() if c}
