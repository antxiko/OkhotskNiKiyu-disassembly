# Under the hood

| | |
|---|---|
| Lines of BASIC | 1,542, all explained |
| Program, BASIC and machine code | 42,198 bytes |
| Data | 92,865 bytes |
| Named BASIC routines | 110 |
| Messages translated | 588 |
| Pictures | 75 |

The listings rebuild **all four tape sides, byte for byte**. Many lines share an explanation with their neighbours, and the routines repeated in the five parts carry theirs once. A little over 40% of the machine code is commented. The comments are in Spanish.

| Tape | sha1 |
|---|---|
| 1, side A | `899464bb164bfeaee04f34476a0ebd531fbf22a8` |
| 1, side B | `7c3cfa727759b92a58efe5caa32cdf3d8a7e4acd` |
| 2, side A | `4b37a507ecedf13c980efe14a43861352c9b2b8c` |
| 2, side B | `56566e540bebdd6bb13708235d84a1ef32dea947` |

## BASIC with three helpers

Each part is a BASIC program of 200 to 360 lines. Only three things are in machine code, under 700 bytes: **writing a message by its number, writing a text and tracing a picture**.

A message may start with a special character: `#`, "the same as another one"; `*`, **"this is not a text, it is the place to go to"**. So a single order serves both to talk and to change places (`escribe_mensaje`, in `src/escena1.asm`).

## Pictures that are orders

![tracing a picture](imagenes/trazo.gif)

What is stored is not the dots but **how to draw them**: a line from here to there, fill, change colour. The program hands each order to the very routine BASIC uses for `LINE` and `PAINT`. The 75 pictures take up about 29 KB, title included. [Here they all are](THE-PICTURES.html).

## The tape runs inside out

The loader reads each byte **with its bits flipped**, and after every 256 comes their sum. When it is done, it puts a `RUN` where BASIC keeps what you type, and sets it going as if you had typed it (`arranca_el_basic`, in `src/cargador4.asm`).

## What has been checked

- The tapes are rebuilt whole, and the sums of their 520 chunks come out right.
- Every picture was traced by the game's own routine, on our emulator. For the music, the password and the credits one line of the BASIC was replaced by a jump to the one we wanted.
- The solution was **read in the program, not played from start to finish**.
- There is a fan version on disk for the Turbo R. We have not opened it.
- It has not been tried on a real MSX.
