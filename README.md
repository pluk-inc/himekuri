<h1 align="center">Himekuri 日めくり</h1>

<p align="center">
  <img src="docs/app-icon.png" width="128" alt="Himekuri app icon" />
</p>

<p align="center">
  A Japanese page-a-day tear-off calendar that lives on your Mac desktop.
</p>

<p align="center"><img alt="Platform" src="https://img.shields.io/badge/platform-macOS%2012%2B-blue" />&nbsp;<img alt="Swift" src="https://img.shields.io/badge/swift-5.0-orange" />&nbsp;<img alt="License" src="https://img.shields.io/badge/license-MIT-green" />&nbsp;<img alt="Status" src="https://img.shields.io/badge/status-brand%20new-yellow" /></p>

<p align="center">
  <a href="https://buymeacoffee.com/pluk">
    <img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" height="42" alt="Buy Me a Coffee" />
  </a>
</p>

---

> When the day is done, grab the page and rip it off. The sheet resists, the
> fibers crackle, and the torn piece flutters off the bottom of your screen.
> Tomorrow is underneath. There is no undo — that's the whole point.

<p align="center">
  <img src="docs/theme-showa.png" width="420" alt="Himekuri's Shōwa Print page sitting on the desktop" />
</p>

## ⚠️ Read this first

**This project is days old.** Version 0.1.x, written over a couple of
evenings, open-sourced early because it's more fun that way.

- Expect bugs. There are no automated tests — none, not one.
- Layouts, preferences, and internals will change without ceremony.
- **Tearing is irreversible by design.** Release builds have no "Reset to
  Today" — if a bug tears a page you didn't mean to tear, that day is gone.
  Only development builds get an escape hatch.
- It has been tested on exactly one Mac. macOS 12–13 support is claimed by the
  deployment target and the code paths, not by anyone actually running it there.
- The animations are not where I want them (see [Help wanted](#help-wanted)).

This is a little fun project — a toy about paper, not a productivity tool.
Nothing here is serious. Please don't run your life on it.

## Installation

Grab the signed and notarized DMG:

**[Download the latest build](https://api.amore.computer/v1/apps/pluk.himekuri/download)** ·
[himekuri.app](https://himekuri.app)

Himekuri lives in the menu bar and updates itself through Sparkle. There's no
Homebrew cask yet.

## Print styles

Seven of them, switched from the menu bar. Same paper, same physics, different press.

<table>
  <tr>
    <td align="center"><img src="docs/theme-showa.png" width="240" alt="Shōwa Print" /><br /><b>Shōwa Print</b><br /><sub>1960s Japanese print, the default</sub></td>
    <td align="center"><img src="docs/theme-swiss.png" width="240" alt="Minimal Swiss" /><br /><b>Minimal Swiss</b><br /><sub>Grid, red, and a lot of air</sub></td>
    <td align="center"><img src="docs/theme-brutalist.png" width="240" alt="Brutalist" /><br /><b>Brutalist</b><br /><sub>Heavy mono blocks</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/theme-office.png" width="240" alt="Retro Office" /><br /><b>Retro Office</b><br /><sub>American memo calendar</sub></td>
    <td align="center"><img src="docs/theme-koyomi.png" width="240" alt="Koyomi" /><br /><b>Koyomi</b><br /><sub>Traditional lunar almanac</sub></td>
    <td align="center"><img src="docs/theme-huangli.png" width="240" alt="Huangli" /><br /><b>Huangli</b><br /><sub>Green almanac (黄历), 八卦 wheel, see-through stock</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/theme-tongsheng.png" width="240" alt="Tong Sheng" /><br /><b>Tong Sheng</b><br /><sub>Red-ink lunisolar almanac (通勝), on see-through stock</sub></td>
    <td></td>
    <td></td>
  </tr>
</table>

## Features

- **Real paper physics** — the top sheet is a verlet-integrated 11×14 grid with
  inextensible distance constraints and stiff bending constraints
  (`Paper/PaperSim.swift`), simulated in 3D so the bulge toward you is what
  shortens the on-screen page, exactly like real paper. It's rendered by warping
  the printed page through an `SKWarpGeometryGrid` every frame.
- **Tearing that behaves like tearing** — pull down, or flip the sheet up from
  the bottom edge. Fibers part along the staple seam, stress focuses at the
  crack tip, and past a threshold the crack runs away and the page comes off in
  your hand. Pull and let go and the page rests *half-torn* — that damage is
  permanent.
- **The throw carries** — the freed sheet inherits your hand's direction and
  speed, sails up past the staples if you flicked it upward, then planes and
  sways down past the bottom of the screen in its own click-through window.
- **Three ways to sit on the desktop** — floating above your windows, as a
  normal window, or pinned just above the desktop icons, where it stays put
  during Mission Control and never joins the window cycle.
- **Weeks that start where you start yours** — Saturday, Sunday, or Monday,
  from the menu bar. The mini month grid relays itself, the header names follow
  their own days, and the week number is counted from the same first column, so
  a Monday-start page never quietly disagrees with itself. The red and the blue
  stay on the two ends of the week — the days between them print plain.
- **Real calendars, not decoration** — the Japanese era (令和, read from the
  system Japanese calendar so a future era change needs no app update), rokuyō,
  lunar dates with leap months (閏/闰), and the sexagenary year with its zodiac
  animal on the Huangli page.
- **A lunisolar calendar underneath, and an almanac on top of it** — the
  calendar layer (`Model/Lunisolar.swift`) has the lunar month and whether it
  runs 30 days (大) or 29 (小), leap months, the moon's phase, the 24 solar
  terms computed from the sun's actual ecliptic longitude
  (`Support/Astro.swift`), and the festivals that hang off both — including
  除夕, which is the last day of the twelfth month whether that falls on the
  29th or the 30th. The almanac layer (`Model/Huangli.swift`) lays judgement
  over that date: the day's stem and branch, its 納音 element, which of the 28
  mansions is on duty, which of the twelve officers holds the day and so what
  it is 宜 and 忌 for, the zodiac it 沖s, the lucky directions, and which of
  the twelve double-hours sit on the yellow road. Both are pure arithmetic on a
  date — no tables to expire, no network. The day pillars were checked against
  printed 通勝 calendars three years apart.
- **Two almanacs, two presses, two registers** — 通勝 and 黄历 are the same
  system under a Cantonese and a Mandarin name, so the shared model is called
  neither (`Model/Almanac.swift`) and each page is set the way its own name is
  used. Tong Sheng is the Hong Kong and Southeast Asian book: red on white,
  traditional characters, a ruled table with the twelve double-hours as a grid,
  and the Hijri date those pads carry. Huangli is the mainland one: green on
  white, simplified characters, double-ruled, the weekday standing in a filled
  column, the 八卦 wheel between the day's 宜 and 忌, and no Hijri line.
- **Almanac stock you can see the desk through** — both almanac pages are
  printed on paper thin enough to read your desktop through, the way the real
  newsprint pads are. Only the paper fades; the ink stays at full strength, so
  the page is still legible over whatever is behind it. The other five styles
  are opaque.
- **Procedural sound** — the rustle, the crackle, and the rip are synthesized at
  tear time. No audio files ship with the app.
- **The pad never turns its own page.** Miss a day and yesterday is still
  hanging there, waiting for you to deal with it.
- **Localized** menu bar in English, Japanese, and Simplified Chinese —
  including the print-style names, so the almanac pages appear as 黄历 and
  通胜 on a Chinese system rather than as romanizations. ("Tong Sheng" was
  Mandarin pinyin of a Cantonese word, which served neither reader.)
- **No network, no accounts, no telemetry.** The only thing it phones is the
  Sparkle update feed.

## Help wanted

**The animations are the part I'm least happy with, and the main reason the repo
is open** — the falling sheet is hand-authored waypoints rather than anything
that knows about air or mass, and it reads as "swaying rectangle" instead of
paper. If you know SpriteKit, Metal, SwiftUI performance, or the actual
aerodynamics of falling paper, everything wrong with it is written up in
[issue #2](https://github.com/pluk-inc/himekuri/issues/2), broken into pieces
you can take one at a time.

Smaller things to pick up: [the Koyomi layout's hole on single-digit
days](https://github.com/pluk-inc/himekuri/issues/3), [no CI at
all](https://github.com/pluk-inc/himekuri/issues/4), and [untested
multi-display behaviour](https://github.com/pluk-inc/himekuri/issues/5). The
full list lives in
[Issues](https://github.com/pluk-inc/himekuri/issues).

## Requirements

- macOS 12 (Monterey) or later
- Apple Silicon or Intel

Two touches need newer systems and are skipped quietly otherwise: the falling
page's ripple needs the Metal shader support added in macOS 14, and Launch at
Login needs `SMAppService` from macOS 13.

## Building from source

```sh
git clone git@github.com:pluk-inc/himekuri.git
cd himekuri
open himekuri.xcodeproj
```

Build and run the `himekuri` scheme. Xcode 26 or later is required (the app icon
is an Icon Composer `.icon` bundle). Swift Package Manager resolves
[Sparkle](https://github.com/sparkle-project/Sparkle) on first build — it's the
only dependency.

Version numbers live in `Version.xcconfig`, the Sparkle feed in `Info.plist`, and
the sandbox entitlements in `himekuri.entitlements`.

## Project layout

```
himekuri/App/       Menu-bar app delegate, borderless window, window modes
himekuri/Model/     Calendar store, day info, print themes, proverbs
himekuri/Paper/     Paper solver, SpriteKit scene, Metal shaders
himekuri/Views/     The pad, the six page layouts, the falling sheet
himekuri/Support/   Sound, haptics, metrics, shapes, seeded random
scripts/            Release automation
Version.xcconfig    Marketing & build version (single source of truth)
```

## Releasing

Releases go through [Amore](https://amore.computer) — build, sign, notarize,
DMG, S3 upload, and Sparkle appcast in one shot, followed by a GitHub release:

```sh
scripts/release.sh                  # version from Version.xcconfig
scripts/release.sh --version 0.2.0  # bump + release
```

The script needs a clean working tree, a matching `CHANGELOG.md` section, and an
authenticated `amore` CLI.

## Contributing

Pull requests are very welcome, especially on anything under
[Help wanted](#help-wanted). For larger changes, open an issue
first so we don't both rewrite the paper solver.

1. Fork the repo and branch from `main`.
2. Run the app and verify the change by hand — tear a few pages. There's no test
   suite to lean on.
3. Keep PRs focused; one logical change per PR.
4. Match the surrounding Swift style. No formatter is enforced: mirror nearby
   code, and keep the comments that explain *why* the paper behaves the way it does.

<h2 align="center" style="color: #8a8a8a;">Special Sponsor</h2>

<br />

<p align="center">
  <a href="https://pluk.sh">
    <img src="docs/sponsors/pluk-logo.png" height="54" alt="Pluk" />
  </a>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://amore.computer">
    <img src="docs/sponsors/amore-logo.png" height="54" alt="Amore" />
  </a>
</p>

## Support

Himekuri is free and MIT-licensed. If it made you smile, you can
[buy us a coffee](https://buymeacoffee.com/pluk).

## Acknowledgments

- [Amore](https://amore.computer) — macOS release automation (signing, notarization, DMG, hosting, appcast)
- [Sparkle](https://sparkle-project.org) — Auto-update framework
- [Origami Simulator](https://origamisimulator.org) — Amanda Ghassaei's solver, the model the paper simulation is written in the spirit of
- Every 日めくり pad that ever hung in a Japanese kitchen

## License

[MIT](LICENSE)
