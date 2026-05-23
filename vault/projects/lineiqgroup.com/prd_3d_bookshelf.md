# PRD — 3D Bookshelf szekció az About oldalon

*Kidolgozva: 2026. május 23. | Grill session alapján*
*Kapcsolódik: [[weboldal_architektura]], [[wiki/design_language]], [[wiki/vallalati_kultura]]*

---

## Problem Statement

A LineiQ About ("Rólunk") oldala jelenleg nem kommunikálja, milyen gondolkodásmód és szellemi háttér formálta a csapatot. Az oldal statikus szöveges bemutatkozás, ami nem különbözik semmiben egy átlagos ügynökségi "About" oldaltól. A LineiQ Awwwards-szintű minőséget céloz meg, amihez a vizuális élménynek is ezen a szinten kell állnia.

## Solution

Egy 3D interaktív könyvespolc szekció az About oldalon, amely bemutatja az öt könyvet, amelyek a LineiQ kultúráját és gondolkodásmódját formálták. A felhasználó rákattint egy könyv gerincére, a könyv kiemelkedik a polcról, elfordul és kinyílik. A kinyílt könyvben bal oldalon egy kiemelt idézet a szerzőtől, jobb oldalon a LineiQ kommentárja arról, miért formálta a csapatot ez a gondolat. A polc enyhén követi az egér mozgását, egy fizikai piros lámpa világítja meg a jelenetet, és a szekció fokozatos sötétedéssel lép be a viewport-ba.

## User Stories

1. As a potential client visiting the About page, I want to see what intellectual foundations shaped LineiQ, so that I can judge whether their thinking aligns with mine.
2. As a visitor, I want to click on a book spine and see it animate out of the shelf and open, so that I feel I'm interacting with a real object, not a flat UI.
3. As a visitor, I want to read a curated quote from each book alongside LineiQ's personal commentary, so that I understand not just what they read but how they think about it.
4. As a visitor, I want the bookshelf to subtly follow my mouse cursor, so that the section feels alive and responsive.
5. As a visitor on mobile, I want the same 3D bookshelf experience without lag or frame drops, so that the site feels professional regardless of device.
6. As a visitor, I want the currently open book to close with a natural two-phase animation (pages close, then book slides back) before another book opens, so that the interaction feels physical and intentional.
7. As a visitor, I want the section to fade in from darkness as I scroll, with the shelf materializing first, then the title appearing letter by letter, so that the moment feels cinematic.
8. As a visitor with reduced motion preferences, I want the section to respect `prefers-reduced-motion` and show content without animation, so that the experience remains accessible.
9. As a visitor, I want to see realistic book covers (spine, front, back) on each book, so that I recognize the actual books and the shelf feels authentic.
10. As a visitor, I want to close an open book by clicking outside it or clicking another book, so that the interaction is intuitive without needing explicit close buttons.
11. As a visitor, I want the red lamp on the shelf to cast visible colored light on the books, so that the scene has visual warmth and brand presence.
12. As a visitor, I want the Fraunces title letters to slide up individually and the Kranky subtitle letters to appear with hand-drawn rotation, so that the typography animation reflects the brand's dual personality of precision and character.

## Implementation Decisions

### 3D Engine

React Three Fiber (R3F) az egyetlen 3D dependency. A `@react-three/drei` utility library-ből a `Html` komponens szolgálja a hibrid rendering megoldást. A `@react-three/fiber` kezeli a scene graph-ot, kamerát és render loop-ot.

### Bookshelf Scene Architecture

A 3D jelenet egyetlen R3F `Canvas` komponens, amely a szekció fekete háttérbe ágyazódik. A jelenet elemei:

- **Polc mesh** — egyszerű box geometria, fa anyag (later textúrázható)
- **5 könyv mesh** — egyenként box geometria eltérő vastagságokkal, WebP textúrák a gerincre, előlapra és hátlapra (later fázis, kezdetben szín alapú)
- **Piros lámpa** — fizikai tárgy a polcon (mesh + point light `#DA0303` színnel)
- **Spotlight** — felülről, drámai megvilágítás
- **Kamera** — perspektív, fixált pozíció, nem mozgatható a felhasználó által

### A könyvek

| # | Könyv | Szerző |
|---|-------|--------|
| 1 | Principles | Ray Dalio |
| 2 | Atomic Habits | James Clear |
| 3 | Zero to One | Peter Thiel |
| 4 | The Hard Thing About Hard Things | Ben Horowitz |
| 5 | Deep Work | Cal Newport |

Az adatok hardcoded array-ként élnek a komponensben (`const BOOKS = [...]`), tartalmazzák: cím, szerző, idézet, LineiQ kommentár, gerinc/borító szín (később textúra path).

### Mouse-Tracking Rotation

Aszimmetrikus rotáció: vízszintesen max ±8 fok, függőlegesen max ±3 fok. Az egér pozíciója a viewport közepéhez viszonyított offset alapján számolódik. A rotáció damped spring karakterű — GSAP `ease: "power3.out"` lerp interpolációval, nem lineáris követés. Mobilon kikapcsol (nincs egér), a polc statikusan áll.

### Könyv Interakció — Animációs Szekvencia

**Nyitás (4 fázis):**
1. Könyv kiemelkedik a polcról (`translateZ` előre)
2. Könyv elfordul a felhasználó felé (gerincnézetből frontális nézetbe)
3. Könyv kinyílik (előlap rotáció `rotateY` a gerinc mentén)
4. HTML overlay megjelenik a kinyílt könyv pozíciójában

**Bezárás (4 fázis, tükrözve):**
1. HTML overlay eltűnik
2. Könyv becsukódik (előlap visszafordul)
3. Könyv visszafordul gerinc-nézetbe
4. Könyv visszasüllyed a polcra

Egyszerre csak egy könyv lehet nyitva. Ha egy másik könyvre kattintanak, az aktuális bezárul, majd az új nyílik.

### Kinyílt Könyv — Hibrid Rendering

A kinyílt könyv tartalma HTML overlay, nem 3D textúra. A `@react-three/drei` `Html` komponense pozicionálja a DOM elemet a 3D könyv mesh-hez igazítva. Ez megőrzi a teljes tipográfiai rendszert (Fraunces, Wix Madefor Display, design tokenek, subpixel rendering).

**Bal oldal:** Idézet Fraunces display méretben + szerző neve label stílusban alatta.
**Jobb oldal:** LineiQ kommentár — Kristóf vagy Áron szavaival, Wix Madefor Display body szöveggel.

### Szekció Scroll Belépő

Az előző szekció aljáról fokozatos háttér sötétedés (`background-color` transition fehérből feketébe), a polc a sötétből materializálódik (`opacity: 0, scale: 0.95 → opacity: 1, scale: 1`). A sorrend:

1. Polc materializálódik
2. Fraunces cím betűnkénti slide-up animáció (`y: 30, opacity: 0 → y: 0, opacity: 1`, stagger ~0.03s)
3. Kranky aláírás betűnkénti megjelenés (`scale: 0 → 1`, enyhe random `rotation: ±5deg`, stagger ~0.04s)

GSAP ScrollTrigger vezérli az egész szekvenciát.

### Szekció Struktúra

Fekete háttér (`section--dark`). A cím felül, középre igazítva:
- Fraunces: "Irodalom, ami formál minket."
- Kranky: "Shelf made millionaires"

A polc alatta, horizontálisan központozva a `--container-max: 1440px` containerben.

### Megvilágítás

- Egy spotlight felülről, fehér vagy halvány meleg fény
- Egy fizikai piros lámpa mesh a polcon a könyvek mellett, `PointLight` komponenssel `color="#DA0303"`, `intensity` és `distance` finomhangolva, hogy halvány accent legyen, ne domináns

### Mobil Stratégia

A teljes 3D jelenet fut mobilon is. Performance optimalizációk:
- Alacsonyabb polygon count a meshekre
- Kisebb textúra felbontás mobilon
- Shadow map kikapcsolás vagy csökkentett felbontás
- `devicePixelRatio` limitálás (`Math.min(window.devicePixelRatio, 2)`)
- Mouse-tracking rotáció kikapcsol (nincs egér)
- A könyvek tap-re nyílnak

Ha a teljesítmény nem tartható 60fps-en, fallback stratégia: 2D carousel az idézetekkel.

### Accessibility

- `prefers-reduced-motion`: animációk kikapcsolnak, tartalom statikusan megjelenik
- A könyvek `tabIndex` és `aria-label` attribútumokkal elérhetők keyboard navigációval
- Az open/close állapot `aria-expanded`-del jelezve
- A HTML overlay tartalom screen reader-ek számára olvasható

### Könyv Textúrák (Later Fázis)

A könyvek gerincére, előlapjára és hátlapjára valódi fotó textúrák kerülnek WebP formátumban. Ez a mechanika elkészülte után történik, kezdetben szín alapú placeholder.

## Testing Decisions

A jó teszt külső viselkedést ellenőriz, nem implementációs részletet. A 3D jelenet vizuális természete miatt a tesztelés elsősorban manuális és böngésző alapú.

### Manuálisan tesztelendő:
- Könyv kattintás → nyitási animáció szekvencia (4 fázis lefut sorrendben)
- Nyitott könyv bezárása → bezárási animáció szekvencia (4 fázis visszafelé)
- Könyv váltás: nyitott könyv bezárul, új könyv nyílik
- Mouse-tracking rotáció: a polc természetesen követi az egeret
- Scroll belépő: sötétedés → polc → Fraunces → Kranky sorrend
- Mobil: tap interakció, 60fps teljesítmény, nincs mouse-tracking
- `prefers-reduced-motion`: animációk nélkül is megjelenik a tartalom
- Keyboard navigáció: Tab-bal elérhető könyvek, Enter-rel nyitás/zárás

### Unit tesztelésre alkalmas modulok:
- A `BOOKS` adatstruktúra validálása (minden könyvnek van-e idézete, kommentárja, szerzője)
- Az animációs szekvencia állapotgépe (IDLE → OPENING → OPEN → CLOSING → IDLE)

## Out of Scope

- CMS integráció a könyv tartalmakhoz (5 statikus könyv, hardcoded)
- Könyv belső lapozás (a kinyílt könyvben nincs page-turn)
- Több sor könyv vagy polc bővíthetőség
- Dark mode toggle (az egész szekció natívan fekete)
- Könyvek drag-and-drop átrendezése
- Könyvek linkje külső oldalra (Amazon, Goodreads)
- A "Rólunk" oldal többi szekciójának implementálása
- Academy vagy egyéb aloldalak

## Further Notes

- A "Shelf made millionaires" szójáték szándékos: a "self" → "shelf" csere a könyvek sikerben betöltött szerepére utal.
- A Fraunces + Kranky együttes használata ebben a szekcióban a design language frissített szabályát követi (2026-05-23): a két font hierarchikusan együtt élhet, ha a Fraunces a headline és a Kranky az aláírás.
- A piros lámpa nem elvont fényforrás, hanem fizikai tárgy a 3D jelenetben — mesh + point light együtt.
- A könyvek befelé néznek a polcon (gerinc a felhasználó felé), ez a természetes polc-pozíció.
- Performance a legfontosabb nem-funkcionális követelmény: ha mobilon nem tartható a 60fps, 2D fallback-re kell váltani.
