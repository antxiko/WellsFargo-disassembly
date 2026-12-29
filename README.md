# Wells & Fargo - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Wells & Fargo** (Topo Soft, 1988) for the MSX, a tape with the game and, after it, the ending.

- **100 %** of the binary explained: 12,342 bytes of code and 51,016 of named data; not one byte unassigned.
- **85.9 %** of the instructions commented, 698 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- All four stages, screen by screen: [THE ROAD](docs/THE-ROAD.md).
- Infinite lives, the key that hangs the game and leftovers of an earlier version: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/WellsFargo-disassembly/>
(in Spanish: <https://antxiko.github.io/WellsFargo-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `wellsfargo.tsx` (sha1 `10ccf685...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
