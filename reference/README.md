# The original game

Everything here comes from the Agat preservation site:
<https://agatcomp.ru/agat/Software/Game/Lost2/Kling.shtml>

| File        | Purpose                                                          |
| ----------- | ---------------------------------------------------------------- |
| `KLING.rar` | Original archive, unmodified: disk image `KLING.DSK` and a note. |
| `KLING.gif` | Original screenshot, unmodified.                                 |
| `KLING.bas` | The complete BASIC program, decoded from the disk image.         |
| `ZVUK2.asm` | Disassembly of `ЗВУК2`, the tone routine loaded by line 5.       |

The game consists of these two programs only; the rest of the disk is the system.

`KLING.bas` is a readable UTF-8 listing, not a file to load on an Agat:

- BASIC tokens are expanded, and spacing around them is normalised.
- Text in quotes is converted from KOI-7 to Cyrillic. Latin letters that the
  author typed inside Russian words are kept as they are.
- Long variable names (`DR`, `KL`, `BR`, `T0`, ...) come from the name table
  stored after the program.

Main variables: `DR(x,y,1..3)` klings, bases and stars per sector;
`KL(i,1..3)` x, y and energy of each kling; `BR$(x,y)` the 24x24 sector;
`D(1..5)` device damage; `E` energy; `P` lasers; `T`, `T0` current and start time;
`D`, `F` sector; `U`, `V` position in the sector; `Q` klings left.

## Copyright

The author of the game is unknown. We hold no copyright in these files and claim
none; the repository's MIT license does **not** cover them. They are included as
is, for educational purposes only, and will be removed on request.
