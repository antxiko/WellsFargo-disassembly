# El juego

![la pantalla de carga](../imagenes/pantalla_carga.png)

Llevas una **diligencia** por el Oeste, de posta en posta. Van dos hombres: el **cochero** lleva las riendas y el **pistolero** dispara desde el techo. Te atacan bandidos a pie y a caballo, y el camino está lleno de baches.

Hay **cuatro fases**, cada una más larga que la anterior. Al final de cada una está la [posta](EL-FINAL.html), donde se cambian los caballos.

![una partida](../imagenes/partida.gif)

*Jugado con las teclas.*

## Las teclas

| | |
|---|---|
| Arriba y abajo | **Q** y **A** |
| Izquierda y derecha | **O** y **P** |
| Disparar, o tumbarse | **ESPACIO** |
| Cambiar de puesto | **C**, solo cuando queda un hombre |

**No toques la H**: [cuelga el juego](SECRETOS-Y-FALLOS.html).

En el menú, el **0** empieza. El **1** es para un jugador y el **2** para dos. En los dos casos pregunta si quieres teclado o joystick; se confirma con **RETURN**, que en la pantalla llaman ENTER.

![el menú](../imagenes/menu.gif)

- **Un jugador:** los dos hombres te hacen caso a la vez. Al empujar a la derecha, el coche va a la derecha y el rifle apunta a la derecha.
- **Dos jugadores:** el 1 empieza de cochero y el 2 de pistolero. Solo hay una rutina para el joystick, así que tiene que ir uno con el teclado y otro con el joystick. En nuestro emulador es el del **puerto 2**.

## Las riendas

![el coche, los caballos y los dos hombres](../imagenes/diligencia.png)

El coche se mueve en las cuatro direcciones, entre las casas y el canto de abajo. No acelera ni frena: el camino pasa siempre igual de deprisa.

![lleva el coche](../imagenes/lleva_el_coche.gif)

*Sin enemigos: se ha escrito en la memoria para que no salga nadie más.*

## El rifle

El pistolero apunta en **ocho direcciones**. Para girar el rifle tarda unos pasos.

![las ocho direcciones](../imagenes/pistolero.png)

![dispara](../imagenes/dispara.gif)

*Sin enemigos: se ha escrito en la memoria para que no salga nadie más.*

- Cada pulsación es **una bala**. No hay disparo automático: hay que soltar y volver a pulsar.
- Si **dejas apretado** el disparo, el pistolero **se tumba**. Tumbado no le dan las balas ni lo tiran los baches.

![se tumba](../imagenes/se_tumba.gif)

*Sin enemigos: se ha escrito en la memoria para que no salga nadie más.*

![una bala le pasa por encima](../imagenes/bala_por_encima.gif)

*Se ha puesto una bala enemiga justo debajo del pistolero.*

Al cochero le dan siempre: él no se puede tumbar.

## Las vidas

Son los números azules de arriba. Cada jugador tiene **siete hombres**, y cada fase acabada da **dos más** a cada uno.

Cuando muere uno, de la portezuela sale **el relevo**, y el relevo es siempre el cochero. Si el muerto era el pistolero, el que llevaba las riendas coge el rifle.

![matan al pistolero](../imagenes/matan_al_pistolero.gif)

*Se ha puesto una bala enemiga justo debajo del pistolero.*

![matan al cochero](../imagenes/matan_al_cochero.gif)

*Se ha puesto una bala enemiga justo debajo del cochero.*

Cuando un jugador gasta los siete, **su puesto se queda vacío**: sin cochero el coche no obedece, y sin pistolero nadie dispara. Con la **C**, el que queda pasa de un puesto al otro.

![el cambio con la C](../imagenes/cambio_con_la_c.gif)

*Se ha dejado al jugador 1 sin vidas, con una bala justo debajo. El pistolero coge las riendas y el coche vuelve a obedecer.*

La partida se acaba cuando no queda ninguno, o cuando **el coche se rompe** por los [baches](LOS-ENEMIGOS.html).

![os eliminan](../imagenes/os_eliminan.gif)

*Se ha dejado a cada jugador con su último hombre y se les han puesto balas debajo.*

## Los puntos

- **7** por cada pantalla de camino.
- **50** por cada bandido o jinete.

Al empezar, el récord es de 1.000 puntos.
