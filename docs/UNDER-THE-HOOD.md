# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `10ccf68536ef8b6e676a79165e404eddf1602e77` |
| Bytes in the listings | 63,358 |
| Code | 12,342 bytes |
| Data, all of it named | 51,016 bytes |
| Instructions | 6,132, commented 5,270: 85.9% |

Reassembled, the eight listings give **the whole tape, byte for byte**.

The names of the routines, the variables and the data are written by hand, and so are some **nine hundred comments**. The rest, more than four in five, are written by a program of ours from those names.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft presentation |
| `cargador.asm`, `lector.asm` | read the tape |
| `paginas.asm`, `ranuras.asm` | look for the RAM |
| `portada.asm` | the loading screen |
| `juego.asm` | the game |
| `final.asm` | the saloon, loaded separately |

![the presentation](imagenes/presentacion.gif)

## A reader that wipes itself out

The last block of the game **lands on top of the routine that is reading it**. It does not fail because there is another copy lower down (0x4A75) and the routine jumps to it with the first bit it reads.

## The scenery

It is 50 **pieces** of 32 by 32 dots. A screen is seven pairs of pieces, fourteen bytes, and a stage is just a list of screen numbers.

![the pieces](imagenes/trozos.png)

The pieces carry their colours as on a Spectrum, one per 8 by 8 cell, and they are translated on the way to the screen.

## The screen, in columns

The game numbers the cells of the screen **from top to bottom** instead of side to side. That way a whole column is consecutive bytes, and sending the window costs much less.

## The figures

There are 48. Each carries its own mask, and they are drawn with the road in a separate buffer. The whole coach is six figures: the body, the horses, two wheels and two men.

![the coach](imagenes/coche.png)

![the horses](imagenes/caballos.png)

![the wheels](imagenes/ruedas.png)

![the driver](imagenes/cochero.png)

![lying down](imagenes/pistolero_tumbado.png)

![the falling man](imagenes/hombre_que_cae.png)

![the replacement](imagenes/relevo.png)

![the door](imagenes/portezuela.png)

![the bullet](imagenes/bala.png)

At a pothole the body goes down and the wheels go up: the program **writes an instruction** (`neg`) into the middle of its own routine to turn the bounce around.

## The scoreboard

![the scoreboard](imagenes/marcador.png)

*As it comes on the tape, before the figures are drawn.*

The coach in the middle is what the stagecoach has left: each blow wipes a line, from the top down.

| What it does | `juego.asm` |
|---|---|
| one step of the game | `vuelta_principal` (0xA7A3) |
| houses, trees and rocks | `pinta_el_decorado` (0xACF5) |
| the strip at the bottom | `mueve_el_suelo` (0xAEC6) |
| the mountains | `mueve_la_sierra` (0xAC53) |
| any figure | `pinta_una_figura` (0xADE5) |
| the window, to VRAM | `a_la_pantalla` (0xDC0F) |
| the reins | `lleva_el_coche` (0xB7D2) |
| the rifle | `apunta` (0xB834) |
| one bullet, or lying down | `dispara` (0xB8A3) |
| whether the bump throws him off | `sube_al_techo` (0xB34A) |
| one life less, and where the cheat writes | `matan_a_uno` (0xB3DA) |
| another man, from inside the coach | `sale_el_relevo` (0xB505) |
| the C key | `cambio_de_puesto` (0xB90A) |
| the one on foot | `pon_un_bandido` (0xBB7E) |
| the one that rides alongside | `jinete_1` (0xBD0B) |
| the one that rides across | `jinete_2` (0xBEF9) |
| the potholes | `coche_contra_baches` (0xC02A) |
| changing the horses | `escena_de_la_posta` (0xC829) |
| reads the ending from the tape | `carga_el_final` (0xC720) |
| W, E, S and T | `mira_el_truco` (0xDDC4) |
| the key that hangs it | `tecla_h` (0xDE57) |
| the random numbers | `azar` (0xBA70) |
| the music and the effects | `toca_la_musica` (0xDEFF) |


## Checked

- The 36 screens, the 48 figures, the five ground strips, the loading screen and the saloon, dot by dot against what the game draws.
- The bullets, lying down, the potholes, the replacements, C, the points, the fourteen lives, the cheat, H and the two lives per stage.
- All four stages run from end to end, with the lives and the coach topped up from memory.

**Not checked:** we have not tried it on a real MSX. We have not won a game by playing. The copies have been compared, not played. And nobody has heard these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `wellsfargo.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
