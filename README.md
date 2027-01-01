# Okhotsk ni Kiyu - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Okhotsk ni Kiyu** (ASCII, 1985) for the MSX, two tapes holding five BASIC programs and their machine code routines.

- **100 %** of the binary explained: 42,198 bytes of program and 92,865 of named data; not one byte unassigned.
- All **1,542 lines of BASIC** explained, 110 named routines.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The whole script, 588 messages, from Japanese into English and Spanish: [THE SCRIPT](docs/THE-SCRIPT.md).
- The 75 pictures and the solution: [THE INVESTIGATION](docs/THE-INVESTIGATION.md).
- The four tape images go in the root as `okhotsk1.cas` to `okhotsk4.cas`; the sha1 of each is in UNDER THE HOOD.

The site: <https://antxiko.github.io/OkhotskNiKiyu-disassembly/>
(in Spanish: <https://antxiko.github.io/OkhotskNiKiyu-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `okhotsk1.cas ... okhotsk4.cas` (sha1 `899464bb...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
