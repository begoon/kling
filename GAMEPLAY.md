# How to play

You command a lone starship. You win by destroying every kling in the galaxy
within 40 moves. There are usually about 29 of them; the opening orders give the
exact number.

## The map

- The galaxy is 8x8 sectors, and each sector is 24x24 cells. `СЕКТОР 5 X 1`
  means column 5, row 1.
- You see one sector at a time: `#` is you, `@` a kling, `$` a base, `*` a star.
- Klings never move. Objects are reshuffled each time you enter a sector, and
  surviving klings return to full health.

## Commands

| Key                       | What it does |
| ------------------------- | ------------ |
| `1` Двигатель (engine)    | Asks for a course, then a distance. A distance of 1 is one sector (24 cells), 0.5 is half of one. Costs 5 energy plus 2 per unit of distance. |
| `2` Дальний радар (radar) | Shows klings, bases and stars in every sector. Free. |
| `3` Фазор (phasor)        | Asks how much energy to fire. Hits every kling in the sector, and is much stronger up close. |
| `4` Лазер (laser)         | Asks for a course and destroys the first thing in the way, including your own base. You have 10 shots. |
| `5` Приборный щит (instrument panel) | Shows time left, energy, lasers and damage. Free. |
| `6` Окончание игры (quit) | Counts as desertion. |

Courses run clockwise. Fractions such as 1.5 are allowed.

```
    8  1  2
     \ | /
  7 -- # -- 3
     / | \
    6  5  4
```

## How a turn works

- **Time passes only when you use the engine**, one unit per flight whatever the
  distance. One long flight is better than several short ones.
- **Klings shoot when you enter their sector, and after each move or shot** while
  any are left there. Closer klings hit harder, and strong hits also break
  equipment.
- Each flight has a 30% chance of a meteorite damaging something. Broken
  equipment repairs itself as you fly. With a broken engine you only drift 0.2.
- **Stopping next to a base**, diagonals included, restores energy to 3000 and
  lasers to 10, and repairs everything.
- Within a sector, stars, klings and bases block your way. A flight that leaves
  the sector goes straight to its destination.

## How you lose

- Your energy reaches zero, from kling fire or from your own spending.
- Time runs out.
- You quit.

After the game ends, type `RUN` at the `]` prompt to play again.

## Tips

1. Check the radar first, then plan a route through sectors with several klings.
2. A kling has 350 energy. A phasor shot does roughly 30 x energy / distance²
   (distance in cells). Killing a kling 10 cells away takes about 1200 energy,
   but only about 300 from 5 cells.
3. Use lasers on distant klings lined up with you, and phasors on close ones or
   groups.
4. There are only about 3 bases, so save them for when you are low, and watch
   where you aim.
5. Do not cancel a laser shot at the course prompt: the shot is lost anyway.
6. With about 29 klings and 40 moves a full win is hard. The number of klings
   varies, so an easier galaxy is sometimes just a `RUN` away.
