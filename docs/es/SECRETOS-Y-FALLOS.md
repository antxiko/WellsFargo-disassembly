# Secretos y fallos

## Vidas infinitas: W, E, S y T

**Jugando**, pulsa a la vez **W, E, S y T**, *west*, "oeste". No sale ningún aviso, pero desde ahí las vidas ya no se gastan. Dura hasta que apagues. El coche se sigue rompiendo a los diez baches.

![el truco](../imagenes/truco.gif)

*Se pulsan las cuatro teclas y luego se pone una bala debajo del pistolero.*

Las cifras de las vidas, en cambio, **se vuelven locas**: con cada muerto suben. Del 7 pasan a **una estrella**, luego a 13 y a 19. El truco (`mira_el_truco`, 0xDDC4) quita las restas de `matan_a_uno` (0xB3DA), pero no la instrucción que ajusta el número para pintarlo, y esa suma seis cada vez. Es solo el dibujo: vidas hay siempre siete.

## La H cuelga el juego

Pulsar la **H** en plena partida lo deja muerto. Parece una pausa a medio quitar: la rutina (`tecla_h`, 0xDE57) salta a la dirección 0x0040, donde no hay nada, y detrás quedan unos bytes que esperaban una tecla. El programa resbala por la memoria vacía hasta el **cargador**, que sigue ahí, y ese llama a una rutina que ya no existe.

*Comprobado en el emulador. En las copias que hemos comparado, esa parte es igual.*

## Una versión anterior, detrás del final

El trozo de cinta del final acaba con **1.649 bytes de basura** (0xB98F). No lo es: es **código del propio juego**, el de los relevos, las riendas, el rifle y los baches, tal como estaba en una versión anterior.

- Es igual que el definitivo menos en **20 bytes**.
- **Siete** son direcciones, y todas dan seis menos: a esa versión le faltaban **seis bytes** por el medio.
- Los otros **trece** están estropeados, uno exacto de cada 128: ahí hay un 0xFF.

## Cosas que no llegaron a usarse

- **Un jinete que apunta hacia atrás.** Está dibujado y no sale nunca. Los jinetes solo disparan hacia delante, aunque te hayan adelantado.

![el jinete que no sale](../imagenes/jinete_que_no_sale.png)

- **Dos viajeros más.** En la posta solo baja uno, pero están escritas las rutinas de otros dos (0xC977 y 0xC983). Nadie las llama.
- **La tercera voz** de la música del final.
- **Ocho letras** de la fuente.

## Azar, pero poco

El juego saca los números al azar de un contador del procesador que solo tiene **128 valores**, y los pide muy seguidos, así que uno decide los siguientes. Hemos probado los 128:

- El **jinete que cruza** tiene una lista de quince sitios por donde salir. Solo uno de los 128 valores lo hace aparecer, y siempre **por el mismo sitio**, el duodécimo.
- El **jinete que te acompaña** usa seis de sus quince.
- Los **baches**, ocho de quince.

*Probado en nuestro emulador, llamando a las rutinas del juego con cada valor.*

## Si la cinta se lee mal, no avisa

El cargador comprueba la suma de cada bloque, pero **nadie mira el resultado**: con un error de lectura el juego arranca igual y falla después.

## Va a menos de cuatro pasos por segundo

En cada paso rehace la ventana entera en la memoria y luego la manda a la pantalla. Un paso son unos **catorce cuadros** de los cincuenta que tiene un segundo. A veces la imagen se ve partida: no es cosa de nuestros GIF.
