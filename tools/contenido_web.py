#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Okhotsk ni Kiyu'
EDITOR = 'ASCII'
ANIO = 1985
REPOSITORIO = 'https://github.com/antxiko/OkhotskNiKiyu-disassembly'
SHA1 = '899464bb164bfeaee04f34476a0ebd531fbf22a8'
TAM = 135063
CODIGO = 42198
DATOS = 92865
RUTINAS = 110
INSTRUCCIONES = 1542
COMENTARIOS = 1542


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Okhotsk ni Kiyu</em> es un juego de ASCII de 1985 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Okhotsk ni Kiyu</em> is a 1985 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Okhotsk ni Kiyu - desensamblado comentado',
        'claim': 'La novela policiaca que <b>Yuji Horii</b> escribi&oacute; un a&ntilde;o antes de <em>Dragon Quest</em>. '
                 'Aqu&iacute; est&aacute; <b>entera en espa&ntilde;ol</b>: los 588 mensajes, los 75 dibujos, la soluci&oacute;n '
                 'paso a paso y los autores que cogen el tel&eacute;fono.',
        'ficha': ['<b>ASCII, 1985</b>',
                  '<b>Guion de Yuji Horii</b>',
                  'dos cintas, cinco partes',
                  '<b>1.542 l&iacute;neas de BASIC</b>',
                  '<b>MSX</b>',
                  'Volcado <b>899464bb...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer las cintas</b> o de '
                 '<b>ejecutarlas</b> en un emulador nuestro.'},
 'en': {'titulo': 'Okhotsk ni Kiyu - commented disassembly',
        'claim': 'The detective story <b>Yuji Horii</b> wrote a year before <em>Dragon Quest</em>. Here it is <b>in full, in '
                 'English</b>: all 588 messages, the 75 pictures, the solution step by step, and the authors who answer the '
                 'phone.',
        'ficha': ['<b>ASCII, 1985</b>',
                  '<b>Written by Yuji Horii</b>',
                  'two tapes, five parts',
                  '<b>1,542 lines of BASIC</b>',
                  '<b>MSX</b>',
                  'Dump <b>899464bb...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the tapes</b> '
                 'or <b>running them</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'ten orders and an assistant', 'diez &oacute;rdenes y un ayudante'),
  ('THE-INVESTIGATION.html',
   'LA-INVESTIGACION.html',
   'The investigation',
   'La investigaci&oacute;n',
   'solved, step by step',
   'resuelta, paso a paso'),
  ('THE-SCRIPT.html', 'EL-GUION.html', 'The script', 'El guion', '588 messages, translated', '588 mensajes, traducidos'),
  ('THE-PICTURES.html', 'LOS-DIBUJOS.html', 'The pictures', 'Los dibujos', 'all 75', 'los 75'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'four, in MP3', 'cuatro, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'the authors answer the phone',
   'los autores cogen el tel&eacute;fono')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'five BASIC programs', 'cinco programas BASIC')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
