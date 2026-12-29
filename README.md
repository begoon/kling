# КЛИНГ — Космические Войны

A browser reconstruction of **Клинг / Космические Войны**, a Russian-language
*Star Trek*–style game originally written for the Soviet **Агат-9** computer
(an Apple II–compatible machine).

**▶ [Play online](https://begoon.github.io/kling/)**

![Kling screenshot](kling.png)

## About the original

The original game was distributed on Agat-9 floppies (НГМД 840) and catalogued
on the Agat preservation site:

- <https://agatcomp.ru/agat/Software/Game/Lost2/Kling.shtml>

The author of the original Agat game is **unknown**; agatcomp.ru lists it as
"Разыскивается!" (wanted). All credit for the original concept, design, and
artwork belongs to its original author(s). This project is a fan
reimplementation made for preservation and educational purposes, and is not
affiliated with or endorsed by the original author(s) or with agatcomp.ru.

If you are the original author, or have information about them, please reach
out via the agatcomp.ru contacts so the historical record can be completed.

## About this reimplementation

A single self-contained HTML file: no dependencies, no build step. Open
`index.html` in any modern browser.

It is a line-by-line port of the original BASIC program, which is kept in
[`reference/`](reference/). The 32x32 colour text screen, the texts, the rules,
the random distributions, the melodies and even the bugs follow the original.

- Commands: `1` Двигатель, `2` Дальний радар, `3` Фазор, `4` Лазер,
  `5` Приборный щит (the instrument panel, not a shield), `6` Окончание игры
- Courses go clockwise: 1 up, 3 right, 5 down, 7 left; fractions are allowed
- 8x8 sectors of 24x24 cells, and 40 units of star time to destroy all klings
- Stop next to a base (`$`) to refuel, rearm and repair everything
- As on the Agat, the game ends at the BASIC prompt: type `RUN` to play again

See [GAMEPLAY.md](GAMEPLAY.md) for the full rules and tips.

What is not exact:

- The letter shapes seen on the original screenshot are copied from it; the
  others are drawn in the same style.
- Pauses and drawing speed are estimates, not measured on a real Agat.
- The sound and speed buttons and the touch keypad are additions.

## Testing against the original

```
node test/compare.js 1000
```

The test runs `reference/KLING.bas` in a small BASIC interpreter next to the
port, with the same random numbers and keystrokes, and compares the screens and
the `CALL 770` sounds at every prompt.

## Files

| File              | Purpose                                              |
| ----------------- | ---------------------------------------------------- |
| `index.html`      | The game, a single self-contained HTML file.         |
| `GAMEPLAY.md`     | How to play: rules, commands and tips.               |
| `kling.png`       | Screenshot.                                          |
| `reference/`      | The original game: disk archive, listing, screenshot.|
| `test/compare.js` | Comparison of the port with the original listing.    |
| `LICENSE`         | MIT license for this reimplementation.               |

## License and copyright

The [MIT License](LICENSE) covers only the code written for this repository.
It does **not** cover the original game: the files in `reference/`, and the
game's texts, music and design reproduced in `index.html`.

We hold no copyright in the original *Клинг* and claim none. Its author is
unknown. The original is included as is, for educational and preservation
purposes only, and will be removed on request: please open an issue.
