# Secrets and bugs

## Infinite lives: W, E, S and T

**While playing**, hold **W, E, S and T** together. There is no sign that anything happened, but from then on lives do not run out. It lasts until you switch off. The coach still falls apart after ten potholes.

![the cheat](imagenes/truco.gif)

*The four keys are pressed and then a bullet is placed below the gunman.*

The figures for the lives, on the other hand, **go mad**: they rise with every death. From 7 they go to **a star**, then to 13 and to 19. The cheat (`mira_el_truco`, 0xDDC4) removes the subtractions from `matan_a_uno` (0xB3DA), but not the instruction that adjusts the number for display, and that one adds six each time. It is only the drawing: there are always seven lives.

## H hangs the game

Pressing **H** in the middle of a game kills it. It looks like a half-removed pause: the routine (`tecla_h`, 0xDE57) jumps to address 0x0040, where there is nothing, and behind it are a few bytes that waited for a key. The program slides through empty memory down to the **loader**, which is still there, and that calls a routine that no longer exists.

*Checked on the emulator. In the copies we have compared, that part is the same.*

## An earlier version, after the ending

The piece of tape with the ending finishes with **1,649 bytes of rubbish** (0xB98F). Except it is not: it is **the game's own code**, the part for the replacements, the reins, the rifle and the potholes, as it was in an earlier version.

- It matches the final one except in **20 bytes**.
- **Seven** are addresses, and every one is six lower: that version was missing **six bytes** somewhere in the middle.
- The other **thirteen** are damaged, exactly one in every 128: there is an 0xFF there.

## Things that were never used

- **A rider aiming backwards.** He is drawn and never appears. The riders only shoot forwards, even when they have overtaken you.

![the rider that never appears](imagenes/jinete_que_no_sale.png)

- **Two more passengers.** Only one gets off at the post, but the routines for two others are written (0xC977 and 0xC983). Nobody calls them.
- **The third voice** of the closing music.
- **Eight letters** of the font.

## Random, but not very

The game gets its random numbers from a processor counter that has only **128 values**, and asks for them in quick succession, so one decides the next ones. We tried all 128:

- The **rider that crosses** has a list of fifteen places to come in. Only one of the 128 values makes him appear, and always **at the same place**, the twelfth.
- The **rider that comes alongside** uses six of his fifteen.
- The **potholes**, eight out of fifteen.

*Tried on our emulator, calling the game's routines with each value.*

## If the tape loads badly, it does not tell you

The loader checks the sum of each block, but **nobody looks at the result**: after a reading error the game starts anyway and fails later.

## It runs at under four steps a second

At each step it rebuilds the whole window in memory and then sends it to the screen. One step is about **fourteen frames** of the fifty in a second. Sometimes the picture looks split: that is not our GIFs.
