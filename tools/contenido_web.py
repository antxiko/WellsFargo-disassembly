#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Wells & Fargo'
EDITOR = 'Topo Soft'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/WellsFargo-disassembly'
SHA1 = '10ccf68536ef8b6e676a79165e404eddf1602e77'
TAM = 63358
CODIGO = 12342
DATOS = 51016
RUTINAS = 698
INSTRUCCIONES = 6132
COMENTARIOS = 5270


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Wells & Fargo</em> es un juego de Topo Soft de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Wells & Fargo</em> is a 1988 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Wells & Fargo - desensamblado comentado',
        'claim': 'Una diligencia, dos hombres y <b>cuatro viajes de posta en posta</b>. Uno lleva las riendas y el otro dispara '
                 'desde el techo. Con <b>el camino entero</b>, la escena del final y <b>vidas infinitas</b> pulsando <b>W, E, S '
                 'y T</b> a la vez.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>uno</b> o <b>dos</b> jugadores',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>10ccf685...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Wells & Fargo - commented disassembly',
        'claim': 'A stagecoach, two men and <b>four journeys from post to post</b>. One holds the reins and the other shoots '
                 'from the roof. With <b>the whole road</b>, the ending and <b>infinite lives</b> by holding <b>W, E, S and '
                 'T</b> together.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>one</b> or <b>two</b> players',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>10ccf685...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the reins, the rifle and the lives',
   'las riendas, el rifle y las vidas'),
  ('THE-ROAD.html',
   'EL-CAMINO.html',
   'The road',
   'El camino',
   'all four stages, screen by screen',
   'las cuatro fases, pantalla a pantalla'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'bandits, riders and potholes',
   'bandidos, jinetes y baches'),
  ('THE-ENDING.html',
   'EL-FINAL.html',
   'The post and the ending',
   'La posta y el final',
   'the fresh horses and the saloon',
   'los caballos de refresco y la taberna'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune, a gallop and a shot',
   'una m&uacute;sica, un galope y un tiro'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'in Spanish, translated',
   'todos, traducidos al ingl&eacute;s')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'W-E-S-T, the H key and an older version',
   'W-E-S-T, la tecla H y una versi&oacute;n anterior'),
  ('THE-COPIES.html',
   'LAS-COPIAS.html',
   'The copies',
   'Las copias',
   'what each edition changes',
   'qu&eacute; cambia en cada edici&oacute;n')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
