# Por dentro

| | |
|---|---|
| Líneas de BASIC | 1.542, todas explicadas |
| Programa, BASIC y máquina | 42.198 bytes |
| Datos | 92.865 bytes |
| Rutinas del BASIC con nombre | 110 |
| Mensajes traducidos | 588 |
| Dibujos | 75 |

Los listados rehacen **las cuatro cintas, byte a byte**. Muchas líneas comparten explicación con las de alrededor, y las rutinas que se repiten en las cinco partes la llevan una vez. Del código máquina está comentado algo más del 40 %.

| Cinta | sha1 |
|---|---|
| 1, cara A | `899464bb164bfeaee04f34476a0ebd531fbf22a8` |
| 1, cara B | `7c3cfa727759b92a58efe5caa32cdf3d8a7e4acd` |
| 2, cara A | `4b37a507ecedf13c980efe14a43861352c9b2b8c` |
| 2, cara B | `56566e540bebdd6bb13708235d84a1ef32dea947` |

## Un BASIC con tres ayudas

Cada parte es un programa BASIC de 200 a 360 líneas. Solo tres cosas van en código máquina, menos de 700 bytes: **escribir un mensaje por su número, escribir un texto y trazar un dibujo**.

El mensaje puede empezar por una letra especial: `#`, «es el mismo que otro»; `*`, **«no es un texto, es el sitio adonde se va»**. Así una sola orden sirve para hablar y para cambiar de sitio (`escribe_mensaje`, en `src/escena1.asm`).

## Dibujos que son órdenes

![trazando un dibujo](../imagenes/trazo.gif)

No se guardan los puntos, sino **cómo se dibujan**: línea de aquí a allí, rellena, cambia de color. El programa le pasa cada orden a la misma rutina que usa el BASIC para `LINE` y `PAINT`. Los 75 dibujos ocupan unos 29 KB, con el título incluido. [Aquí están todos](LOS-DIBUJOS.html).

## La cinta va al revés

El cargador lee cada byte **con los bits cambiados**, y detrás de cada 256 va su suma. Cuando acaba, mete un `RUN` donde el BASIC guarda lo que se escribe, y lo pone en marcha como si lo hubieras tecleado (`arranca_el_basic`, en `src/cargador4.asm`).

## Qué se ha comprobado

- Las cintas se rehacen enteras, y las sumas de sus 520 trozos salen bien.
- Cada dibujo lo ha trazado la rutina del propio juego, en nuestro emulador. Para las músicas, la contraseña y los créditos se ha cambiado una línea del BASIC por un salto a la que interesaba.
- La solución está **leída en el programa, no jugada de principio a fin**.
- Hay una versión de aficionado en disquete para Turbo R. No la hemos abierto.
- No está probado en un MSX de verdad.
