# LineiQ Web — Claude Code Context

A LineiQ ügynökség weboldala. Ez a fájl Claude Code kontextusa a web projekthez.
Szervezeti tudásbázis (vault): `../vault/` — minden stratégiai, design és projekt kérdésnél ott keresd.

---

## Tech stack

Next.js App Router, GSAP + ScrollTrigger, Lenis, CSS Custom Properties.
Fontok: Fraunces (display/headline), Wix Madefor Display (body/nav), Kranky (aláírás, max egy szó).

---

## Kritikus szabályok

Piros `#DA0303` és neonzöld `#8CFF00` soha nem kerül egyszerre ugyanabba az elembe. Kivétel: gomb click animáció glitch pillanata.

Kranky kizárólag angol szöveg, display méretben, maximum egy szó vagy rövid mondat szekciónként. Fraunces-szal nem lehet ugyanazon a szekción belül.

GSAP + Lenis: `useEffect` hookokban, `typeof window !== 'undefined'` guard-dal. Lenis scroll eseményt át kell adni a GSAP ticker-nek (`gsap.ticker.add`).

Parallax, custom kurzor és ambient animációk sebessége mobilon kikapcsol. `prefers-reduced-motion` mindig érvényesül.

---

## Vault referenciák

Teljes design rendszer (CSS tokenek, animáció, komponensek): `../vault/wiki/design_language.md`
Projekt kontextus (státusz, komponens lista): `../vault/projects/lineiq_weboldal/weboldal.md`
Szervezeti háttér (ki vagyunk, mi a LineiQ): `../vault/home.md`
