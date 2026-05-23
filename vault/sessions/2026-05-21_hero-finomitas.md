# Session összefoglaló — 2026-05-21

**Téma:** Hero szekció copy és vizuális finomítás — angol headline, animált háttér ghost word, organikus blob

---

## Mit csináltunk

A főoldal Hero szekciója kapott egy iterált makeover-t. A magyar headline (`Felejtsd el az átlagost. A megszokottat.`) visszaállt angolra `Forget being / ordinary.` formára — a magyar megfogalmazás nyersen hangzott, az angol megoldás összhangban van a többi angol signature elemmel a brand-en belül (`noise off.`, `say hi.`, `proof.`). A háttérbe egy parallax ghost word került `átlagos`, italic Fraunces, szürke (`--color-muted`), inline SVG `text` + görbe `path` strikethrough-val. A strikethrough görgetésre `stroke-dashoffset` animációval rajzolódik be — ez adja a "fogalom áthúzása" vizuális momentumot.

A korábbi téglalap háttérelem helyét egy organikus SVG blob vette át, nyolc Bézier-szegmenses amőba forma `--color-surface` kitöltéssel. Felül érintkezik a viewporttal és túlnyúlik balra, parallax-szal lassan lefelé halad scrollra.

A GSAP ScrollTrigger paraméterek több iteráción át finomítva, végül: ghost word `y: window.innerHeight * 0.7` ellentartással kifut a viewport tetején ~100vh scrollnál, strike animáció `30% top`-nál fejeződik be — tehát a vonalrajzolás jóval a szó exit-je előtt készen van, és a szó nem lóg át a következő szekcióba.

Érintett fájlok: `C:\lineiq\web\web\src\app\components\Hero.tsx`, `Hero.module.css`.

## Következő lépés

A `/munkaink` és `/mit-nyujtunk` aloldalak érdemi tartalmának kidolgozása továbbra is a soron következő blokk — case study layout és setup/retainer részletes folyamat oldal. A blob forma és a ghost word véglegesnek számítanak, de ha új design ötlet jön, könnyen finomíthatók.

## Megjegyezni

A ghost word `y` szorzó és a strike scroll-tartomány érzékenyek a hero magasságára (`end: "bottom top"` heroHeight-relatív). Ha a hero tartalom változik és a magasság jelentősen módosul, a `0.7` szorzót és a `30% top`-ot újra kell hangolni, hogy az exit timing 100vh körül maradjon. Alternatíva fix pixel scroll tartomány lenne (`end: () => "+=" + window.innerHeight * X`), ha a hero magasság függetlenség fontos.

A blob `--color-surface` (#F4F4F4) elég halvány. Ha későbbi iterációban markánsabb háttér kell, `--color-border` (#E0E0E0) vagy custom rgba érhető el design tokenként.
