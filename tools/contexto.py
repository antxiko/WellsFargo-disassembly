#!/usr/bin/env python3
"""Segunda pasada de tools/anota.py: lo que solo dice "vuelve", "lo aparta" o "avanza en la tabla" pasa a decir que, de donde y para que.

Lo saca del propio codigo: a que push corresponde cada pop y que se llama entre medias, que tabla lleva HL o DE, que se acaba de comparar,
para que es un cero y cuantas vueltas da un bucle. Lo escrito a mano no se toca.
"""
import re

RP = {0xC5: "BC", 0xD5: "DE", 0xE5: "HL", 0xF5: "A y banderas", 0xC1: "BC", 0xD1: "DE", 0xE1: "HL", 0xF1: "A y banderas"}
CC = ["no", "si", "no", "si", "", "", "", ""]
PONE = "el numero lo pone el programa sobre la marcha"
SUMAN = ()   # llamadas que no estropean el puntero
GEN = re.compile(r"^(HL \+ A|DE \+ A|vuelve|lo aparta|lo recupera|cero|es cero\?|a cero\?|avanza en la tabla|avanza el destino|de la tabla, byte (bajo|alto)|"
                 r"lo (lee de|escribe en) (HL|DE)|si (no es|es|no llega|pasa), vuelve|y asi hasta acabar|uno menos|los otros registros|los otros A y banderas|"
                 r"sin interrupciones|con interrupciones|sigue en .*|(no|si|positivo|negativo|salta): sigue en .*|x \d+|entre \d+|el siguiente|cambia DE por HL|espera al VDP|"
                 r"la ficha siguiente|lo copia|acarreo: asi avisa a quien llama|al reves|los bits (altos, abajo|bajos, arriba)|0xFF: se acaba la lista)$")


def generico(t):
    return bool(GEN.match(t))


def limpia(t):
    t = re.sub(r"^(guarda|lo mismo:|el numero) ", "", t or "").strip(" ?")
    return t


class Contexto:
    def __init__(self, mod, nombres, descr, todo, com, fijos):
        self.mod, self.nom, self.des, self.com = mod, nombres, descr, com
        self.todo = todo
        self.fijos = fijos                                    # va + datos + rutinas: que hay en cada direccion
        self.base = {}
        b = None
        for a in mod.ins:
            if a in nombres:
                b = a
            self.base[a] = b

        self.quien = {}                                       # que instrucciones escriben dentro de cada una
        dentro = {a + i: a for a in mod.ins for i in range(1, mod.t.ilen(a))}
        for a in mod.ins:
            o, o2 = mod.b(a), mod.b(a, 1)
            w = mod.w(a, 1) if o in (0x32, 0x22) else mod.w(a, 2) if o == 0xED and o2 in (0x43, 0x53, 0x63, 0x73) or o in (0xDD, 0xFD) and o2 == 0x22 else None
            if w in dentro:
                self.quien.setdefault(dentro[w], []).append(a)

    def op(self, a):
        b = self.mod.b(a)
        if b in (0xDD, 0xFD):
            return b << 8 | self.mod.b(a, 1)
        return b

    def nombre(self, a):
        return self.nom.get(self.base.get(a), "")

    def propio(self, a):
        """El comentario de a, si dice algo."""
        t = self.todo.get(a, "")
        if not t or generico(t) or t.startswith(("lo escribe dentro", "el numero lo pone", "no: ", "si: ", "atras, a 0x", "adelante, a 0x", "si no es cierto", "ya esta:", "fin", "sale ", "repite ")):
            return ""
        if a not in self.com and re.match(r"^(HL|DE|BC|IX|IY|A|L|H|D|E) (al byte|otra vez|pasa|a cero|a la ficha)|^(guarda (BC|DE|HL|IX|IY|A y|A en)|recupera el A|en la pila|saca|y ya esta|HL \+|DE \+|el acarreo|sin contar|lee|es cero|cambia al|vuelve a los|x \d|entre \d|copia )", t):
            return ""
        return limpia(t)

    def pregunta(self, i):
        """El comentario de lo que ha puesto las banderas, tal cual, para saber si es una pregunta."""
        if i == 0 or self.mod.ins[i] in self.mod.ent:
            return ""
        a = self.mod.ins[i - 1]
        t = self.todo.get(a, "")
        return t if t.endswith("?") and not generico(t) else ""

    def toca_a(self, a):
        """Si la instruccion cambia A."""
        o, o2 = self.mod.b(a), self.mod.b(a, 1)
        return o in (0x3E, 0x3A, 0x0A, 0x1A, 0x3C, 0x3D, 0x2F, 0x07, 0x0F, 0x17, 0x1F, 0xF1, 0xDB, 0xCD, 0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE, 0xF6) or 0x78 <= o <= 0x7F \
            or 0x80 <= o < 0xB8 or o in (0xDD, 0xFD) and (o2 == 0x7E or o2 & 0xC7 == 0x86 and o2 != 0xBE) or o == 0xCB and o2 & 7 == 7 and not 0x40 <= o2 < 0x80

    def antes_a(self, i, n=6):
        """De donde sale lo que hay en A."""
        mio = self.mod.b(self.mod.ins[i]), self.mod.b(self.mod.ins[i], 1)
        for j in range(i - 1, max(-1, i - 12), -1):
            if self.mod.ins[j + 1] in self.mod.ent or j < i - n:
                break
            a = self.mod.ins[j]
            if self.toca_a(a):
                if (self.mod.b(a), self.mod.b(a, 1)) == mio or self.mod.b(a) == mio[0] != 0xCB:
                    n += 1                                    # el mismo giro, repetido
                    continue
                t = self.todo.get(a, "")
                return self.propio(a) or (limpia(t[4:]) if t.startswith("lee ") and "que toca" not in t else "")
            if self.mod.b(a) in (0xC9, 0xC3, 0x18):
                break
        return ""

    def llamadas(self, i, j):
        r = []
        for a in self.mod.ins[i + 1:j]:
            o = self.mod.b(a)
            if o == 0xCD or o & 0xC7 == 0xC4:
                w = self.mod.w(a, 1)
                n = self.nom.get(w) or ("la BIOS" if w < 0x200 or w >= 0xF000 else None)
                if n and n not in r:
                    r.append(n)
        return r

    def parejas(self):
        """push y pop que se corresponden, leyendo seguido dentro de cada rutina."""
        par, pila, b = {}, [], None
        for i, a in enumerate(self.mod.ins):
            if a in self.nom and self.base[a] != b:
                if self.mod.b(self.mod.ins[i - 1]) in (0xC9, 0xC3, 0x18) or i == 0:
                    pila = []
                b = self.base[a]
            o = self.op(a)
            if o in (0xC5, 0xD5, 0xE5, 0xF5, 0xDDE5, 0xFDE5):
                pila.append(i)
            elif o in (0xC1, 0xD1, 0xE1, 0xF1, 0xDDE1, 0xFDE1) and pila:
                j = pila.pop()
                par[i], par[j] = j, i
        return par

    def reg(self, o):
        return {0xDDE5: "IX", 0xDDE1: "IX", 0xFDE5: "IY", 0xFDE1: "IY"}.get(o) or RP[o]

    def puntero(self, i, r):
        """Que lleva HL o DE en la instruccion i: lo ultimo que se le puso con nombre."""
        carga = {"HL": (0x21, 0x2A), "DE": (0x11,), "BC": (0x01,)}[r]
        for a in reversed(self.mod.ins[max(0, i - 40):i]):
            o = self.mod.b(a)
            if o in carga:
                w = self.mod.w(a, 1)
                return self.fijos.get(w) or self.propio(a)
            if o == 0xED and self.mod.b(a, 1) == {"HL": 0x6B, "DE": 0x5B, "BC": 0x4B}[r]:
                return self.fijos.get(self.mod.w(a, 2)) or self.propio(a)
            otra = {"HL": (0xE1, 0xEB, 0xD9, 0x26, 0x2E), "DE": (0xD1, 0xEB, 0xD9, 0x16, 0x1E), "BC": (0xC1, 0xD9, 0x06, 0x0E)}[r]
            pone = {"HL": range(0x60, 0x70), "DE": range(0x50, 0x60), "BC": range(0x40, 0x50)}[r]
            if o in otra or o in pone or o == 0xC9 or o & 0xC7 == 0xC4 or o == 0xCD and self.nom.get(self.mod.w(a, 1), "") not in SUMAN:
                break                                         # ya no lleva lo que se le puso
        return ""

    def antes(self, i, n=4):
        """Lo ultimo que se ha dicho del valor de A o de la comparacion."""
        for j in range(i - 1, max(-1, i - n - 1), -1):
            if self.mod.ins[j + 1] in self.mod.ent:           # se puede llegar aqui desde otro sitio
                break
            a = self.mod.ins[j]
            t = self.propio(a)
            if t:
                return t
            if self.mod.b(a) in (0xC9, 0xC3, 0x18):
                break
        return ""

    def despues(self, i, n=6, solo=None):
        for a in self.mod.ins[i + 1:i + 1 + n]:
            o = self.mod.b(a)
            if o in (0xC9, 0xC3, 0x18):
                break
            t = self.propio(a)
            if t and (solo is None or solo(a, o)):
                return t
        return ""

    def pasa(self):
        mod, ins = self.mod, self.mod.ins
        par, out = self.parejas(), {}

        def corto(t, n=52):
            t = re.split(r": |, |; ", t)[0] if len(t) > n else t
            t = t if len(t) <= n else t[:n].rsplit(" ", 1)[0]
            while re.search(r" (de|del|el|la|los|las|en|por|a|al|que|y|o|un|una|su|con|para|lo|se|0x\w*)$", t):
                t = t.rsplit(" ", 1)[0]
            return t
        suma = 0
        for i, a in enumerate(ins):
            t = self.todo.get(a, "")
            if t == PONE and a not in self.com:
                q = [x for x in self.quien.get(a, []) if x != a]
                if q:
                    d = [self.antes(mod.k[x], 3) for x in q]
                    d = next((x for x in d if x), "")
                    out[a] = "el numero se escribe aqui desde %s%s" % (" y ".join("0x%04X" % x for x in q[:3]), ": " + corto(d, 46) if d else "")
                continue
            if a in self.com or not generico(t):
                continue
            o, o2, rut = self.op(a), mod.b(a, 1), self.nombre(a)
            ant, sig, c = ins[i - 1] if i else None, ins[i + 1] if i + 1 < len(ins) else None, None
            if t in ("HL + A", "DE + A"):
                r = t[:2]
                k = 0
                while i - k - 1 >= 0 and self.todo.get(ins[i - k - 1]) == t and k < 4:
                    k += 1
                q = self.puntero(i - k, r)
                c = [("%s + A, sin tocar otros registros%s" % (r, ": " + corto(q) if q else "")), "%s, ya sumado" % r[1], "el acarreo pasa a %s" % r[0],
                     "sin contar %s dos veces" % r[1], "%s, ya sumado: %s listo" % (r[0], r)][k]
            elif o in (0xC5, 0xD5, 0xE5, 0xF5, 0xDDE5, 0xFDE5):
                g = self.reg(o)
                j = par.get(i)
                if j is None:
                    c = "guarda %s: se saca mas adelante, en otra parte" % g
                    if self.mod.b(a) in (0xE5, 0xD5) and sig is not None and mod.b(sig) == 0xC9:
                        c = "la direccion a la que salta el ret"
                else:
                    g2, ll = self.reg(self.op(ins[j])), self.llamadas(i, j)
                    q = self.antes(i, 2) if o in (0xE5, 0xD5, 0xC5) else ""
                    if j == i + 1:
                        c = "%s pasa a %s" % (g, g2)
                    elif g2 != g:
                        c = "guarda %s, que saldra en %s" % (g, g2)
                    elif ll:
                        c = "guarda %s mientras llama a %s" % (g, " y ".join(ll[:2]))
                    elif any(mod.b(x) in (0x10,) for x in ins[i:j]) or any(mod.b(x) in (0xED,) and mod.b(x, 1) == 0xB0 for x in ins[i:j]):
                        c = "guarda %s: el bucle lo gasta" % g
                    else:
                        d = self.propio(ins[i + 1]) or self.despues(i, 5)
                        c = "guarda %s: hace falta para otra cosa%s" % (g, " (" + corto(d, 40) + ")" if d else "")
            elif o in (0xC1, 0xD1, 0xE1, 0xF1, 0xDDE1, 0xFDE1):
                g, j = self.reg(o), par.get(i)
                if j is None:
                    c = "saca %s, que se guardo antes de llegar aqui" % g
                else:
                    g2 = self.reg(self.op(ins[j]))
                    if j == i - 1:
                        c = "y ya esta en %s" % g
                    elif g2 != g:
                        c = "%s, con lo que habia en %s" % (g, g2)
                    else:
                        d = self.despues(i, 4)
                        c = "%s otra vez%s" % (g, ": " + corto(d, 44) if d else ", como en 0x%04X" % ins[j])
            elif o == 0xC9:
                p = mod.b(ant) if ant is not None else 0
                dsc = {0x37: "sale con acarreo", 0xAF: "sale con A a cero y Z", 0xA7: "sale con Z si A es cero, y sin acarreo", 0x3F: "sale con el acarreo del reves"}.get(p)
                if p in (0xFE, 0xB8, 0xB9, 0xBA, 0xBB, 0xBC, 0xBD, 0xBE):
                    dsc = "sale con las banderas de esa comparacion"
                if a in self.nom and self.base[a] == a:
                    c = None
                else:
                    c = "%s%s" % (dsc or "fin", " de " + rut if rut else "")
            elif mod.b(a) & 0xC7 == 0xC0:
                p, preg = self.antes_a(i, 3), self.pregunta(i)
                cond = {0xC0: "no es cero", 0xC8: "es cero", 0xD0: "no hay acarreo", 0xD8: "hay acarreo", 0xE0: "impar", 0xE8: "par", 0xF0: "positivo", 0xF8: "negativo"}[o]
                po = mod.b(ant)
                if po in (0xCD,) or po & 0xC7 == 0xC4:
                    n = self.nom.get(mod.w(ant, 1), "")
                    c = "sale de %s si %s vuelve con %s" % (rut, n or "la llamada", {0xC0: "NZ", 0xC8: "Z", 0xD0: "NC", 0xD8: "C"}.get(o, "eso"))
                elif preg and o in (0xC0, 0xC8):
                    igual = po == 0xFE or po & 0xF8 == 0xB8 or po in (0xDD, 0xFD) and mod.b(ant, 1) == 0xBE or po == 0x90 or po & 0xF8 == 0xA8
                    c = "%s: sale de %s" % ("si" if (o == 0xC8) == igual else "no", rut)
                elif preg:
                    c = "sale de %s si %s" % (rut, {0xD0: "pasa de ahi, o es igual", 0xD8: "no llega"}.get(o, cond))
                elif po == 0xFE or po & 0xF8 == 0xB8 or po in (0xDD, 0xFD) and mod.b(ant, 1) == 0xBE:
                    c = "sale de %s si %s%s" % (rut, {0xC0: "no es igual", 0xC8: "es igual", 0xD0: "es mayor o igual", 0xD8: "es menor"}.get(o, cond), " (" + corto(self.antes(i, 1) or p, 40) + ")" if self.antes(i, 1) or p else "")
                else:
                    m = re.match(r"^es cero\? \((.*)\)$", self.todo.get(ant, "")) if ant is not None else None
                    p = (m[1] if m else "") or p or self.antes(i, 2)
                    c = "sale de %s si %s%s" % (rut, cond, ": " + corto(p, 46) if p else "")
            elif t.startswith(("no: sigue en", "si: sigue en", "sigue en")):
                d = a + 2 + ((o2 ^ 0x80) - 0x80) if mod.b(a) in (0x18, 0x20, 0x28, 0x30, 0x38) else mod.w(a, 1)
                q = self.propio(d) if d in mod.k else ""
                if not q and d in mod.k:
                    q = self.despues(mod.k[d], 4)
                at = "atras" if d < a else "adelante"
                pre = t.split(":")[0] + ": " if ":" in t else ""
                c = "%s%s, a 0x%04X%s" % (pre, at, d, ": " + corto(q, 44) if q else "")
            elif o == 0x23 or t in ("avanza el destino",):
                r = "HL" if o == 0x23 else "DE"
                nx = None
                for x in ins[i + 1:i + 4]:
                    b = mod.b(x)
                    if b in ((0x7E, 0x46, 0x4E, 0x56, 0x5E, 0x66, 0x6E, 0x70, 0x71, 0x72, 0x73, 0x77, 0x36, 0xBE, 0x86, 0xB6, 0xA6, 0xAE) if r == "HL" else (0x1A, 0x12)):
                        nx = x
                        break
                    if b in (0xC9, 0x23, 0x13):
                        break
                q = self.propio(nx) if nx is not None else ""
                w = self.puntero(i, r)
                c = "%s al byte siguiente%s" % (r, ": " + corto(q, 44) if q else " de " + corto(w, 44) if w else (", para la proxima" if nx is None else ", que es el que toca"))
            elif t.startswith("de la tabla, byte"):
                w, d = self.puntero(i, "HL"), self.despues(i, 4)
                alto = t.endswith("alto")
                r = {0x5E: "E", 0x4E: "C", 0x66: "H", 0x56: "D", 0x46: "B"}[mod.b(a)]
                c = "%s, byte %s%s" % (r, "alto" if alto else "bajo", " de " + corto(w, 46) if w else ": " + corto(d, 46) if d else " de la direccion leida")
            elif t in ("lo lee de HL", "lo lee de DE"):
                r = t[-2:]
                w, d = self.puntero(i, r), self.propio(sig) if sig is not None else ""
                c = "lee %s" % corto(w, 56) if w else "lee el byte que toca%s" % (": " + corto(d, 44) if d else "")
            elif t in ("lo escribe en HL", "lo escribe en DE"):
                r = t[-2:]
                w = self.puntero(i, r)
                c = "lo guarda en %s" % corto(w, 56) if w else "lo guarda donde apunta %s%s" % (r, ": " + corto(self.antes(i, 3), 40) if self.antes(i, 3) else "")
            elif t == "cero":
                st = [x for x in ins[i + 1:i + 7]]
                d = ""
                for x in st:
                    b = mod.b(x)
                    if b in (0x32,) or b in (0xDD, 0xFD) and mod.b(x, 1) == 0x77 or b == 0x77:
                        d = self.propio(x)
                        break
                    if b in (0xCD, 0xC3):
                        d = self.propio(x) or self.nom.get(mod.w(x, 1), "")
                        break
                    if b in (0x3E, 0x7E, 0x3A, 0xC9):
                        break
                c = "A a cero%s" % (", para " + corto(d, 50) if d else (" y Z" if sig and mod.b(sig) == 0xC9 else ", y sin acarreo"))
            elif t == "es cero?":
                p = self.antes_a(i)
                s = mod.b(sig) if sig else 0
                c = ("es cero? (%s)" % corto(p, 48)) if p else ("quita el acarreo antes de restar" if s == 0xED else "sin acarreo" if s == 0xC9 else "mira si A es cero")
                if s == 0xED:
                    c = "quita el acarreo antes de restar"
                if s == 0xC9:
                    c = "sale sin acarreo, y con Z si A es cero"
            elif t == "a cero?":
                b = mod.b(a)
                r = {0x78: "BC", 0x7A: "DE", 0x7C: "HL", 0x7B: "DE", 0xB1: "BC", 0xB3: "DE", 0xB5: "HL", 0xB2: "DE"}.get(b, "")
                lazo = any(mod.b(x) in (0x0B, 0x1B, 0x2B) for x in ins[max(0, i - 3):i])
                p = self.antes(i, 3)
                if b in (0xB1, 0xB3, 0xB5, 0xB2):
                    c = "cero si los dos bytes de %s lo son" % r
                else:
                    c = "queda algo en %s?" % r if lazo else "%s es cero?%s" % (r, " (" + corto(p, 40) + ")" if p else "")
            elif t == "uno menos":
                c = "%s, una vuelta menos" % {0x0B: "BC", 0x1B: "DE"}.get(mod.b(a), "la cuenta")
            elif o == 0x10:
                d = a + 2 + o2 - 256
                n, q = None, ""
                if d in mod.k:
                    for x in reversed(ins[max(0, mod.k[d] - 6):mod.k[d]]):
                        if mod.b(x) == 0x06:
                            n = None if any(mod.b(y) in (0x04, 0x05) for y in ins[mod.k[d]:i]) else mod.b(x, 1) or 256
                            q = self.propio(x)
                            break
                    q2 = self.propio(d) or self.despues(mod.k[d], 4)
                    c = "repite desde 0x%04X%s%s" % (d, ", %d vueltas" % n if n else ", B vueltas", ": " + corto(q2, 40) if q2 else "")
            elif t == "los otros registros":
                n = sum(1 for x in ins[mod.k.get(self.base[a], i):i] if mod.b(x) == 0xD9)
                d = self.despues(i, 4)
                c = "%s%s" % ("cambia al otro juego de registros" if n % 2 == 0 else "vuelve a los de antes", ": " + corto(d, 46) if d else "")
            elif t == "los otros A y banderas":
                n = sum(1 for x in ins[mod.k.get(self.base[a], i):i] if mod.b(x) == 0x08)
                d = self.despues(i, 3)
                c = "%s%s" % ("guarda A en el otro juego" if n % 2 == 0 else "recupera el A guardado", ": " + corto(d, 46) if d else "")
            elif t == "sin interrupciones":
                d = self.despues(i, 6)
                c = "sin interrupciones%s" % (" mientras: " + corto(d, 46) if d else ": va a usar la pila o el VDP")
            elif t == "con interrupciones":
                c = "vuelven las interrupciones, y con ellas la musica"
            elif re.match(r"^(x|entre) \d+$", t):
                p = self.antes_a(i, 8) if o in (0x87, 0x0F) or o == 0xCB and o2 & 7 == 7 else self.antes(i, 6)
                c = t + ("" if not p else ": " + corto(p, 46))
            elif t.startswith("los bits"):
                p = self.antes_a(i, 5)
                c = t + (": " + corto(p, 46) if p else "")
            elif t == "el siguiente":
                r = "IX" if mod.b(a) == 0xDD else "IY"
                d = self.despues(i, 5, lambda x, b: b in (0xDD, 0xFD))
                c = "%s al byte siguiente%s" % (r, ": " + corto(d, 44) if d else "")
            elif t == "la ficha siguiente":
                r, q = "IX" if mod.b(a) == 0xDD else "IY", "BC" if o2 == 0x09 else "DE"
                k = next((mod.w(x, 1) for x in reversed(ins[max(0, i - 6):i]) if mod.b(x) == (0x01 if q == "BC" else 0x11)), None)
                c = "%s + %s" % (r, q) if k is None else "%s, %d %s: a lo que sigue" % (r, k if k < 0x8000 else 0x10000 - k, "mas" if k < 0x8000 else "menos")
            elif t == "cambia DE por HL":
                w = self.puntero(i, "HL") or self.antes(i, 2)
                c = "HL pasa a DE%s" % (": " + corto(w, 46) if w else ", y al reves")
            elif t == "espera al VDP":
                c = "tiempo muerto: el VDP no va mas deprisa"
            elif t == "lo copia":
                q, w = self.puntero(i, "HL"), self.puntero(i, "DE")
                c = "copia%s%s" % (" " + corto(q, 40) if q else " BC bytes de HL a DE", " en: " + corto(w, 36) if w else "")
            elif t.startswith("acarreo: asi"):
                c = "acarreo: %s dice que no" % rut if rut else None
            elif t == "al reves":
                c = "el acarreo, del reves: ahora avisa de lo contrario"
            elif t.startswith("0xFF: se acaba"):
                w = self.antes_a(i)
                c = "es 0xFF?%s" % (" (" + corto(w, 48) + ")" if w else "")
            if c:
                out[a] = c
        return out
