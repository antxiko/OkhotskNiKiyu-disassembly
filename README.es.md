# Okhotsk ni Kiyu - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Okhotsk ni Kiyu** (ASCII, 1985) para MSX, dos cintas con cinco programas BASIC y sus rutinas en código máquina.

- **100 %** del binario explicado: 42.198 bytes de programa y 92.865 de datos con nombre; ni un byte sin asignar.
- Las **1.542 líneas de BASIC** explicadas, 110 rutinas con nombre.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El guion entero, 588 mensajes, del japonés al español y al inglés: [EL GUION](docs/es/EL-GUION.md).
- Los 75 dibujos y la solución: [LA INVESTIGACIÓN](docs/es/LA-INVESTIGACION.md).
- Las cuatro imágenes de cinta van en la raíz como `okhotsk1.cas` a `okhotsk4.cas`; el sha1 de cada una está en POR DENTRO.

La web: <https://antxiko.github.io/OkhotskNiKiyu-disassembly/es/>
(en inglés: <https://antxiko.github.io/OkhotskNiKiyu-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `okhotsk1.cas ... okhotsk4.cas` (sha1 `899464bb...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
