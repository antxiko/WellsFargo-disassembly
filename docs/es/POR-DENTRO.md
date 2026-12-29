# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `10ccf68536ef8b6e676a79165e404eddf1602e77` |
| Bytes en los listados | 63.358 |
| Código | 12.342 bytes |
| Datos, todos con nombre | 51.016 bytes |
| Instrucciones | 6.132, comentadas 5.270: el 85,9 % |

Reensamblados, los ocho listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unos **novecientos comentarios**. El resto, más de cuatro de cada cinco, los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm`, `lector.asm` | leen la cinta |
| `paginas.asm`, `ranuras.asm` | buscan la RAM |
| `portada.asm` | la pantalla de carga |
| `juego.asm` | el juego |
| `final.asm` | la taberna, que se carga aparte |

![la presentación](../imagenes/presentacion.gif)

## Un lector que se borra a sí mismo

El último bloque del juego **cae encima de la rutina que lo está leyendo**. No falla porque hay otra copia más abajo (0x4A75) y la rutina salta a ella con el primer bit que lee.

## El decorado

Son 50 **trozos** de 32 por 32 puntos. Una pantalla son siete parejas de trozos, catorce bytes, y una fase es solo una lista de números de pantalla.

![los trozos](../imagenes/trozos.png)

Los trozos llevan los colores como en un Spectrum, uno por casilla de 8 por 8, y se traducen al mandarlos a la pantalla.

## La pantalla, en columnas

El juego numera las casillas de la pantalla **de arriba abajo** en vez de lado a lado. Así una columna entera son bytes seguidos, y mandar la ventana cuesta mucho menos.

## Las figuras

Hay 48. Cada una lleva su máscara, y se pintan con el camino en un bufer aparte. El coche entero son seis figuras: la caja, los caballos, dos ruedas y dos hombres.

![el coche](../imagenes/coche.png)

![los caballos](../imagenes/caballos.png)

![las ruedas](../imagenes/ruedas.png)

![el cochero](../imagenes/cochero.png)

![tumbado](../imagenes/pistolero_tumbado.png)

![el que cae](../imagenes/hombre_que_cae.png)

![el relevo](../imagenes/relevo.png)

![la portezuela](../imagenes/portezuela.png)

![la bala](../imagenes/bala.png)

En un bache, la caja baja y las ruedas suben: el programa **escribe una instrucción** (`neg`) en mitad de su propia rutina para darle la vuelta al bote.

## El marcador

![el marcador](../imagenes/marcador.png)

*Tal como viene en la cinta, antes de poner las cifras.*

El coche del centro es lo que le queda a la diligencia: cada golpe borra una raya, de arriba abajo.

| Qué hace | `juego.asm` |
|---|---|
| un paso del juego | `vuelta_principal` (0xA7A3) |
| casas, árboles y rocas | `pinta_el_decorado` (0xACF5) |
| la tira de abajo | `mueve_el_suelo` (0xAEC6) |
| las montañas | `mueve_la_sierra` (0xAC53) |
| cualquier figura | `pinta_una_figura` (0xADE5) |
| la ventana, a la VRAM | `a_la_pantalla` (0xDC0F) |
| las riendas | `lleva_el_coche` (0xB7D2) |
| el rifle | `apunta` (0xB834) |
| una bala, o tumbarse | `dispara` (0xB8A3) |
| si el bote lo tira | `sube_al_techo` (0xB34A) |
| una vida menos, y donde escribe el truco | `matan_a_uno` (0xB3DA) |
| otro hombre, del coche | `sale_el_relevo` (0xB505) |
| la C | `cambio_de_puesto` (0xB90A) |
| el que va a pie | `pon_un_bandido` (0xBB7E) |
| el que se queda a tu lado | `jinete_1` (0xBD0B) |
| el que cruza | `jinete_2` (0xBEF9) |
| los baches | `coche_contra_baches` (0xC02A) |
| el cambio de caballos | `escena_de_la_posta` (0xC829) |
| lee la escena final de la cinta | `carga_el_final` (0xC720) |
| W, E, S y T | `mira_el_truco` (0xDDC4) |
| la tecla que lo cuelga | `tecla_h` (0xDE57) |
| los números al azar | `azar` (0xBA70) |
| la música y los efectos | `toca_la_musica` (0xDEFF) |


## Comprobado

- Las 36 pantallas, las 48 figuras, las cinco tiras del suelo, la portada y la taberna, punto a punto contra lo que pinta el juego.
- Las balas, tumbarse, los baches, los relevos, la C, los puntos, las catorce vidas, el truco, la H y las dos vidas por fase.
- Las cuatro fases corridas enteras, con las vidas y el coche rellenados desde la memoria.

**Sin comprobar:** no lo hemos probado en un MSX de verdad. No hemos ganado una partida jugando. Las copias se han comparado, no jugado. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `wellsfargo.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
