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

A single self-contained HTML file — no dependencies, no build step. Open
`kling.html` in any modern browser.

Faithful to the mechanics described on the agatcomp.ru page:

- 8×8 galaxy of sectors, 8×8 cells per sector
- Long-range and short-range radars
- Commands: `1` Двигатель · `2` Дальний радар · `3` Фазор · `4` Лазер ·
  `5` Щит · `6` Конец
- Course system 1–8 (1=E, 3=N, 5=W, 7=S) with fractional courses
- Nominal values: energy 3000, lasers 10, kling 350, engine 5 + 2/unit
- Phasor damage falls off as 1/d²
- Docking with a base refills energy and lasers
- Opening "ambush + damaged long-range radar" scenario from the original

## Files

| File         | Purpose                                          |
| ------------ | ------------------------------------------------ |
| `kling.html` | The game — single self-contained HTML file.      |
| `kling.png`  | Screenshot.                                      |
| `LICENSE`    | MIT license for this reimplementation.           |
| `README.md`  | This file.                                       |

## License and copyright

This reimplementation is released under the [MIT License](LICENSE).

**The MIT license applies only to the code in this repository — not to the
original Agat-9 game.** Copyright in the original *Клинг* belongs to its
original (currently unknown) author(s); nothing in this repository is intended
to claim or transfer that copyright. If a rights-holder requests changes or
attribution adjustments, please open an issue.
