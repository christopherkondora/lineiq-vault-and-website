/# LineiQ Weboldal — Projekt Kontextus

*Kapcsolódik: [[home]], [[wiki/design_language]]*
*Web projekt Claude Code kontextus: `~/lineiq/web/CLAUDE.md`*

---

## Mi ez

A LineiQ ügynökség saját weboldala. Az első publikus felület, ami megmutatja a brand szintjét. Indulás: 2026. július, a cégalapítással egy időben.

---

## Tech stack

Next.js App Router, GSAP + ScrollTrigger, Lenis, CSS Custom Properties.
Fontok: Fraunces (display/headline), Wix Madefor Display (body/nav), Kranky (aláírás, max egy szó).

Részletes implementációs megjegyzések: [[wiki/design_language]]

---

## Design tokenek

```css
--color-white:   #FFFFFF
--color-black:   #000000
--color-red:     #DA0303
--color-green:   #8CFF00
--color-surface: #F4F4F4
--color-muted:   #A0A0A0
--color-border:  #E0E0E0

--font-display:   'Fraunces', Georgia, serif
--font-body:      'Wix Madefor Display', system-ui, sans-serif
--font-signature: 'Kranky', cursive

--ease-out-expo:  cubic-bezier(0.16, 1, 0.3, 1)
--duration-fast:   200ms
--duration-base:   400ms
--duration-slow:   700ms
--duration-slower: 1200ms
--duration-crawl:  2000ms

--radius-none: 0px
--radius-sm:   4px
--radius-pill: 999px

--grid-columns:  12
--grid-gutter:   24px
--container-max: 1440px
--container-pad: 48px
```

Részletesen: [[wiki/design_language#szinrendszer]], [[wiki/design_language#tipografia]]

---

## Kritikus szabályok kódoláskor

Piros és neonzöld soha nem kerül egyszerre ugyanabba az elembe — kivétel: gomb click animáció glitch pillanata.

Kranky kizárólag angol szövegként, display méretben, maximum egy szó vagy rövid mondat per oldalszakasz.

Parallax mobilon kikapcsol. Custom kurzor mobilon kikapcsol. Ambient animációk sebessége mobilon csökken.

GSAP ScrollTrigger és Lenis integrációja Next.js-ben `useEffect` hookokban történik `typeof window !== 'undefined'` guard-dal. Lenis scroll eseményét át kell adni a GSAP ticker-nek.

Minden animáció tiszteletben tartja a `prefers-reduced-motion` médialekérdezést.

---

## Komponensek státusza

*(feltöltés folyamatban a sprint során)*
