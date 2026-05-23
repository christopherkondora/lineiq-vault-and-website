# Session összefoglaló — 2026-05-21

**Téma:** LineiQ Group Website PRD publikálása

---

## Mit csináltunk

A tegnapi grill session (lásd `sessions/2026-05-20_weboldal-architektura.md`) alapján megírtuk és publikáltuk a teljes weboldal PRD-t a web projekt local issue trackerébe (`C:\lineiq\web\.scratch\lineiqgroup-website\PRD.md`). A PRD tartalmazza a 26 user story-t, az összes modul specifikációját (8 új modul + 4 módosítandó meglévő), az implementációs döntéseket és a tesztstratégiát (Vitest, IntakeFormStateMachine, AuthGate, CaseStudy data layer).

## Következő lépés

PRD alapján az implementáció elkezdése — ajánlott sorrend: 1) multi-page routing + Navbar refaktor, 2) publikus oldalak (Munkáink, Mit nyújtunk?, Rólunk), 3) AuthModule + portálok.

## Megjegyezni

A Kapcsolat form pontos mezői még Áronnal egyeztetendők — az IntakeFormStateMachine konfigurálhatóra lett tervezve, de a tényleges mezők rögzítése előtt ne kezdődjön el a form implementáció

