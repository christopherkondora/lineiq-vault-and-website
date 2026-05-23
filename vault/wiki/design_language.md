# LineiQ — Design Language
*Verzió: 1.1 | 2026. május*
*Scope: kizárólag LineiQ weboldal és digitális felületek*

---

## 0. Alapelv

A LineiQ vizuális rendszere két erő egyensúlyán alapul: precizitás és személyiség. Az architektúra geometrikus, kontrollált, prémium — a brand aláírása viszont emberkéz nyomát viseli. Az oldal 80%-a feszes, légies struktúra, 20%-a olyan részlet, amit senki más nem csinál pont így.

A vizuális referencia: Locomotive, Awwwards-szintű nyugat-európai ügynökségi esztétika. Az oldal nem magyaráz, nem hízeleg — egyszerűen megmutatja, mi az a szint.

---

## 1. Tech Stack

| Réteg | Technológia | Szerep |
|---|---|---|
| Framework | Next.js (App Router) | Struktúra, SSR, routing, SEO |
| Animáció | GSAP + ScrollTrigger | Scroll animációk, reveal, parallax, SVG stroke |
| Smooth scroll | Lenis | "Olajos" görgetési élmény |
| Stílus | CSS Custom Properties + Tailwind (opcionális utility) | Design tokenek, komponensek |
| Fontok | Google Fonts (Fraunces, Wix Madefor Display, Kranky) | Tipográfiai rendszer |

**Implementációs megjegyzés:** A GSAP ScrollTrigger és a Lenis integrációja Next.js-ben `useEffect` hookokban történik, `typeof window !== 'undefined'` guard-dal. A Lenis scroll eseményét át kell adni a GSAP ticker-nek (`gsap.ticker.add`), hogy a két rendszer szinkronban működjön.

---

## 2. Színrendszer

### 2.1 Alap paletta

```css
:root {
  /* Alap */
  --color-white:   #FFFFFF;
  --color-black:   #000000;

  /* Brand */
  --color-red:     #DA0303;
  --color-green:   #8CFF00;

  /* Szürke skála */
  --color-surface: #F4F4F4;
  --color-muted:   #A0A0A0;
  --color-border:  #E0E0E0;
}
```

### 2.2 Szabályok

**Piros és neonzöld soha nem kerül egyszerre ugyanabba az elembe.** Ez alól egyetlen kivétel létezik: a gomb click animációjának glitch pillanata, ahol a kettő egy töredék másodpercig átfed — ezt a kontrollálatlansága legitimálja.

**A neonzöld kizárólag CTA elemeken és tudatos akcent pontokon jelenik meg.** Nem háttérszín, nem szövegszín általánosan, nem dekoráció.

**A piros a brand hangja.** Vonalelemek, reveal effektek, logó, hangsúlyos brand momentumok.

**A szürke skála funkcionális, nem esztétikai.** Kártyák háttere (`--color-surface`), másodlagos szöveg (`--color-muted`), elválasztók (`--color-border`). Nem keveredik a brand színekkel.

### 2.3 Sötét szekciók

Nincs dark mode kapcsoló. Az oldal egyes szekciói fekete alapon fehér szövegűek — ezek dramaturgiai eszközök, nem mód váltások. A fekete szekciókban a piros és a neonzöld változatlanul működik.

```css
.section--dark {
  background-color: var(--color-black);
  color: var(--color-white);
}
```

---

## 3. Tipográfia

### 3.1 Fontok

```css
/* Google Fonts import */
@import url('https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,100..900;1,9..144,100..900&family=Wix+Madefor+Display:wght@400;500;600;700;800&family=Kranky&display=swap');

:root {
  --font-display:      'Fraunces', Georgia, serif;
  --font-body:         'Wix Madefor Display', system-ui, sans-serif;
  --font-signature:    'Kranky', cursive;
}
```

### 3.2 Szereposztás

| Font | Szerepkör | Hol jelenik meg |
|---|---|---|
| **Fraunces** | Display, headline | H1, H2, szekciócímek, statement szövegek |
| **Wix Madefor Display** | Funkcionális | Navigáció, body copy, CTA szöveg, service leírások, metadata |
| **Kranky** | Vizuális aláírás | Kizárólag: hero accent szó, egyedi statement, soha nem bekezdés |

**Kranky szabályok:**
- Maximum egy szó vagy rövid mondat egy oldalszakaszon belül
- Fraunces-szel együtt használható, ha a hierarchia világos: Fraunces a headline, Kranky az aláírás alatta
- Kizárólag angol nyelvű szövegként használható (magyar ékezetek korlátja miatt)
- Mérete mindig display szintű — sosem body copy méretben

### 3.3 Típusméret skála

```css
:root {
  --text-xs:   0.75rem;    /* 12px — metadata, label */
  --text-sm:   0.875rem;   /* 14px — caption, secondary */
  --text-base: 1rem;       /* 16px — body copy alap */
  --text-lg:   1.125rem;   /* 18px — nagyobb body */
  --text-xl:   1.25rem;    /* 20px — lead szöveg */
  --text-2xl:  1.5rem;     /* 24px — kis headline */
  --text-3xl:  1.875rem;   /* 30px — közepes headline */
  --text-4xl:  2.25rem;    /* 36px — section title */
  --text-5xl:  3rem;       /* 48px — nagy headline */
  --text-6xl:  3.75rem;    /* 60px — hero szint */
  --text-7xl:  4.5rem;     /* 72px — statement */
  --text-8xl:  6rem;       /* 96px — Locomotive-szintű display */
  --text-9xl:  8rem;       /* 128px — maximális display */
}
```

### 3.4 Line height és Letter spacing

```css
:root {
  /* Line height */
  --leading-tight:  1.1;   /* Display, nagy headline */
  --leading-snug:   1.25;  /* Section title */
  --leading-normal: 1.5;   /* Body copy */
  --leading-relaxed:1.75;  /* Hosszú olvasási szöveg */

  /* Letter spacing */
  --tracking-tight:  -0.03em;  /* Nagy display szövegnél */
  --tracking-normal:  0em;
  --tracking-wide:    0.05em;  /* Uppercase label, caption */
  --tracking-widest:  0.15em;  /* Navigation menüpontok */
}
```

### 3.5 Tipográfiai hierarchia — összefoglalás

```css
/* Hero — Fraunces, fluid clamp */
.text-hero {
  font-family: var(--font-display);
  font-size: clamp(3rem, 11vw, 10rem);
  line-height: var(--leading-tight);
  letter-spacing: var(--tracking-tight);
  font-weight: 600;
}

/* Statement — Fraunces, közepes display méret */
.text-statement {
  font-family: var(--font-display);
  font-size: clamp(2.5rem, 7vw, var(--text-7xl));
  line-height: var(--leading-tight);
  letter-spacing: var(--tracking-tight);
  font-weight: 500;
}

/* Section title — Fraunces */
.text-section {
  font-family: var(--font-display);
  font-size: clamp(2rem, 5vw, var(--text-5xl));
  line-height: var(--leading-snug);
  font-weight: 500;
}

/* Body — Wix Madefor Display */
.text-body {
  font-family: var(--font-body);
  font-size: var(--text-base);
  line-height: var(--leading-normal);
  font-weight: 400;
}

/* Navigation — Wix Madefor Display */
.text-nav {
  font-family: var(--font-body);
  font-size: var(--text-sm);
  letter-spacing: var(--tracking-widest);
  text-transform: uppercase;
  font-weight: 500;
}

/* Label — Wix Madefor Display, másodlagos metaadat */
.text-label {
  font-family: var(--font-body);
  font-size: var(--text-xs);
  letter-spacing: var(--tracking-widest);
  text-transform: uppercase;
  font-weight: 500;
  color: var(--color-muted);
}

/* Signature — Kranky, fluid clamp */
.text-signature {
  font-family: var(--font-signature);
  font-size: clamp(3rem, 9vw, 8rem);
  line-height: var(--leading-tight);
  font-weight: 400;
}
```

---

## 4. Térbeli rendszer

### 4.1 Spacing skála

```css
:root {
  --space-xs:  4px;    /* Micro — inline elemek belül */
  --space-sm:  8px;    /* Kis — icon-szöveg gap */
  --space-md:  16px;   /* Közepes — komponensen belüli tér */
  --space-lg:  32px;   /* Nagy — elemek közötti tér */
  --space-xl:  64px;   /* XL — szekciók közötti tér */
  --space-2xl: 96px;   /* 2XL — hero, nagy lélegzetek */
  --space-3xl: 128px;  /* 3XL — oldal szintű tagolás */
}
```

### 4.2 Grid rendszer

```css
:root {
  --grid-columns:    12;
  --grid-gutter:     24px;
  --container-max:   1440px;
  --container-pad:   48px;  /* Oldalsó padding desktop */
  --container-pad-mobile: 20px;
}

.container {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: 0 var(--container-pad);
}

.grid {
  display: grid;
  grid-template-columns: repeat(var(--grid-columns), 1fr);
  gap: var(--grid-gutter);
}
```

**Tervezési elv:** A Locomotive-féle tágas spacing az irány. A szekciók között `--space-xl` és `--space-2xl` értékek dominálnak. A zsúfoltság az ellentéte annak, amit képviselünk.

---

## 5. Sarokrendszer

```css
:root {
  --radius-none:  0px;    /* Kártyák, panelek, éles geometrikus elemek */
  --radius-sm:    4px;    /* Gombok — minimális gesztus */
  --radius-pill:  999px;  /* Pill elemek, tagek — tudatos kontrasztelem */
}
```

**Szabály:** Az íveket és organikus karaktert a Fraunces és a Kranky font viseli — a komponensek geometrikusak és élesek. A `--radius-pill` kizárólag kis méretű, kontraszt célú elemeken jelenik meg (pl. tag badge, language switcher).

---

## 6. Animáció és mozgás

### 6.1 Easing

```css
:root {
  --ease-out-expo:  cubic-bezier(0.16, 1, 0.3, 1);   /* Fő animációs görbe */
  --ease-out-quad:  cubic-bezier(0.25, 0.46, 0.45, 0.94);  /* Kisebb elemek */
  --ease-in-out:    cubic-bezier(0.76, 0, 0.24, 1);   /* Page transitions */
}
```

**Karakter:** Súlyos, lassú, "ease out" mozgás. Az elem gyorsan indul és lassan, elegánsan érkezik meg. Gyors, pattogó animáció nem illeszkedik a rendszerbe.

### 6.2 Időtartamok

```css
:root {
  --duration-fast:    200ms;   /* Micro — hover color változás */
  --duration-base:    400ms;   /* Komponens megjelenés */
  --duration-slow:    700ms;   /* Reveal effektek */
  --duration-slower:  1200ms;  /* Hero animációk, page in */
  --duration-slowest: 1800ms;  /* Narrative vonal berajzolódás */
  --duration-crawl:   2800ms;  /* Radial és Cascade ambient animációk */
  --duration-glacial: 4500ms;  /* Ambient hullámvonal — a leglassabb lélegzés */
}
```

### 6.3 Vonalanimáció rendszer

A vonal a brand alapeleme — a "Line"iQ névből fakadó vizuális identitás. Két szigorúan elkülönített kategória létezik.

Négy vonal típus létezik — két ambient (loopol) és két narrative (egyirányú).

**Ambient vonalak — loopoló háttér:**
- Mindig élnek, nem igényelnek scroll triggert
- Alacsony opacity, háttér z-indexen, soha nem vonják el a figyelmet
- Egy szekcióban csak egy ambient típus él egyszerre

**1. Hullám (Wave) — két SVG path fáziseltolva**

```css
@keyframes ambientWave {
  0%, 100% { transform: translateY(-2%) scaleY(0.95); opacity: 0.4; }
  50%      { transform: translateY(2%)  scaleY(1.08); opacity: 0.85; }
}

/* path:nth-child(1) */
animation: ambientWave var(--duration-glacial) var(--ease-in-out) infinite;

/* path:nth-child(2) — fáziseltolás */
animation: ambientWave var(--duration-glacial) var(--ease-in-out) infinite;
animation-delay: calc(var(--duration-glacial) / -2.4);
opacity: 0.55;
```

**2. Radial cluster — sugárzó függőleges vonalcsoport, általában sarokba húzódva**

```css
@keyframes clusterBreath {
  0%, 100% { transform: scaleY(0.78); opacity: 0.55; }
  50%      { transform: scaleY(1.12); opacity: 1; }
}

.radialCluster line {
  stroke: var(--color-red);
  stroke-width: 1.6;
  transform-origin: bottom center;
  animation: clusterBreath var(--duration-crawl) var(--ease-in-out) infinite;
  /* Minden vonal külön animation-delay: i * 90ms */
}
```

**3. Cascade — lépcsős vízszintes vonalak jobbra igazítva, hullámzó scaleX**

```css
@keyframes cascadeBreath {
  0%, 100% { transform: scaleX(0.85); opacity: 0.55; }
  50%      { transform: scaleX(1);    opacity: 1; }
}

.cascadeLines span {
  height: 1.5px;
  background: var(--color-red);
  transform-origin: right center;
  animation: cascadeBreath var(--duration-crawl) var(--ease-in-out) infinite;
  /* Szélességek: 30%, 45%, 60%, 75%, 90%, 75%, 55% */
  /* Delay-ek: 0, 120, 240, 360, 480, 600, 720ms */
}
```

**Narrative vonalak — scroll-triggered, egyirányú:**
- GSAP ScrollTrigger vagy CSS animation aktiválja
- A vonal "berajzolódik" scaleX(0→1) vagy strokeDashoffset technikával
- Egyirányú: megjelenik, statikusan marad, nem loopol

```css
/* CSS verzió */
@keyframes lineDraw {
  to { transform: scaleX(1); }
}

.narrativeLine span {
  display: block;
  height: 2px;
  background: var(--color-red);
  transform-origin: left center;
  transform: scaleX(0);
  animation: lineDraw var(--duration-slowest) var(--ease-in-out) forwards;
}
```

```javascript
// GSAP verzió — ScrollTrigger
gsap.fromTo(lineElement, 
  { strokeDashoffset: lineLength },
  { 
    strokeDashoffset: 0,
    duration: 1.2,
    ease: "power3.out",
    scrollTrigger: { trigger: lineElement, start: "top 80%" }
  }
);
```

**Szabály:** Egy oldalszakaszon belül csak az egyik kategória lehet jelen. Ha van ambient vonal, ott nem rajzolódik be narrative vonal egyszerre.

### 6.4 Scroll reveal — általános elem megjelenés

```javascript
// Alap reveal — minden tartalom elem
gsap.fromTo(element,
  { y: 60, opacity: 0 },
  {
    y: 0,
    opacity: 1,
    duration: 0.8,
    ease: "power3.out",
    scrollTrigger: {
      trigger: element,
      start: "top 85%",
    }
  }
);
```

### 6.5 Parallax

Párhuzamos rétegekben mozgó elemek scroll-ra. Különböző sebességű rétegek adják a mélység érzetet.

```javascript
// Parallax réteg — GSAP ScrollTrigger
gsap.to(parallaxElement, {
  y: -150,
  ease: "none",
  scrollTrigger: {
    trigger: section,
    start: "top bottom",
    end: "bottom top",
    scrub: true,
  }
});
```

**Mobilon a parallax kikapcsol** — normál scroll veszi át a helyét, teljesítmény és UX okok miatt.

### 6.6 Smooth scroll — Lenis konfiguráció

```javascript
const lenis = new Lenis({
  duration: 1.4,
  easing: (t) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
  smooth: true,
});

// GSAP ticker szinkron
gsap.ticker.add((time) => {
  lenis.raf(time * 1000);
});

gsap.ticker.lagSmoothing(0);
```

---

## 7. Képek és vizuális média

### 7.1 Alapállapot és hover

Minden kép fekete-fehérben jelenik meg alapállapotban. Hover esetén a szín visszatér. Az átmenet lassú és súlyos, `--duration-slow` értékkel.

```css
.image-wrapper img {
  filter: grayscale(100%);
  transition: filter var(--duration-slow) var(--ease-out-expo);
}

.image-wrapper:hover img {
  filter: grayscale(0%);
}
```

### 7.2 Scroll reveal — piros blokk reveal

A kép mögött egy piros blokk húzódik el, és "felfedi" a képet. GSAP ScrollTrigger + clip-path technikával.

```javascript
const tl = gsap.timeline({
  scrollTrigger: {
    trigger: imageWrapper,
    start: "top 80%",
  }
});

// Piros blokk elhúzódik jobbra
tl.fromTo(redBlock,
  { scaleX: 1, transformOrigin: "left" },
  { scaleX: 0, duration: 0.8, ease: "power3.inOut" }
);

// Kép megjelenik alatta
tl.fromTo(image,
  { opacity: 0 },
  { opacity: 1, duration: 0.1 },
  "-=0.1"
);
```

### 7.3 Hover fotó — Locomotive-stílusú lista

Case study és work listáknál a kép nem látható alapban. Hover esetén a kurzor mellé úszik be egy lebegő fotó, a szöveges struktúrát nem törve meg.

```javascript
// Lebegő fotó kurzor követés
document.addEventListener('mousemove', (e) => {
  gsap.to(floatingImage, {
    x: e.clientX - floatingImage.offsetWidth / 2,
    y: e.clientY - floatingImage.offsetHeight / 2,
    duration: 0.6,
    ease: "power3.out",
  });
});

listItem.addEventListener('mouseenter', () => {
  gsap.to(floatingImage, { opacity: 1, scale: 1, duration: 0.4 });
});

listItem.addEventListener('mouseleave', () => {
  gsap.to(floatingImage, { opacity: 0, scale: 0.9, duration: 0.3 });
});
```

---

## 8. Festék elemek

A festék és ecsetvonás a brand aláírása, nem az architektúrája. Dekoratív szerepben jelenik meg néhány kulcsponton — elsősorban piros ecsetvonás SVG textúraként.

**Megjelenési szabályok:**
- Maximum 2-3 ponton az egész oldalon
- Mindig háttér rétegen, sosem tartalmi elem felett
- Alacsony vagy közepes opacity, hogy a szöveg olvashatósága ne sérüljön
- SVG fájlként implementálva, nem CSS-sel rajzolva

**Gomb click animáció — paint splash:**

Kattintáskor a kurzor pozíciójából egy piros vagy neonzöld splash robban ki, majd az oldal navigál. Canvas API vagy SVG animáció alapon.

```javascript
// Paint splash click — Canvas alapú
function createSplash(x, y, color) {
  const canvas = document.createElement('canvas');
  // ... canvas rajzolás, expand + fade out
  // duration: ~600ms, ease out
  // aztán canvas eltávolítás és navigáció
}

button.addEventListener('click', (e) => {
  createSplash(e.clientX, e.clientY, 'var(--color-red)');
  setTimeout(() => router.push(href), 400);
});
```

---

## 9. Kurzor rendszer

### 9.1 Alap custom kurzor

A böngésző alapértelmezett kurzoráját eltávolítjuk. Helyette egy egyedi DOM elem követi az egeret, enyhe lag-gel.

```javascript
const cursor = document.querySelector('.cursor');

document.addEventListener('mousemove', (e) => {
  gsap.to(cursor, {
    x: e.clientX,
    y: e.clientY,
    duration: 0.5,
    ease: "power3.out",
  });
});
```

```css
* { cursor: none; }

.cursor {
  width: 12px;
  height: 12px;
  background: var(--color-black);
  border-radius: 50%;
  position: fixed;
  top: 0; left: 0;
  pointer-events: none;
  z-index: 9999;
  mix-blend-mode: difference;
}
```

### 9.2 Gomb hover — kurzor szöveg átvétel

Ez a LineiQ egyedi, saját interakciós aláírása.

**Mechanics:**
1. Felhasználó a gomb fölé viszi az egeret
2. A gomb szövege `opacity: 0`-ra megy (`--duration-fast` alatt)
3. A kurzor átveszi a gomb szövegét, szöveg-kurorrá alakul
4. `mix-blend-mode: difference` kezeli a színváltást automatikusan — gombon belül fekete, gombon kívül neonzöld
5. Egér elhagyja a gombot — szöveg visszatér, kurzor visszaáll

```javascript
buttons.forEach(btn => {
  const label = btn.querySelector('.btn-label');
  
  btn.addEventListener('mouseenter', () => {
    cursor.textContent = label.textContent;
    cursor.classList.add('cursor--text');
    gsap.to(label, { opacity: 0, duration: 0.15 });
    gsap.to(cursor, { scale: 1, duration: 0.3, ease: "power3.out" });
  });

  btn.addEventListener('mouseleave', () => {
    cursor.textContent = '';
    cursor.classList.remove('cursor--text');
    gsap.to(label, { opacity: 1, duration: 0.2 });
  });
});
```

```css
.cursor--text {
  width: auto;
  height: auto;
  background: transparent;
  border-radius: 0;
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: 600;
  letter-spacing: var(--tracking-wide);
  mix-blend-mode: difference;
  color: var(--color-white);
  padding: 0 4px;
}
```

**Megjegyzés:** Mobilon és touch eszközökön a kurzor rendszer teljesen kikapcsol és az alapértelmezett cursor visszaáll.

---

## 10. Komponensek

### 10.1 Gomb — elsődleges (CTA)

Pill forma, mágneses hover, nyíl animáció. A `btn-label` és `btn-arrow` külön span elemek a gombon belül.

```css
.btn-primary {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  padding: 20px 36px;
  background-color: var(--color-green);
  color: var(--color-black);
  font-family: var(--font-body);
  font-size: var(--text-base);
  font-weight: 700;
  letter-spacing: var(--tracking-wide);
  text-transform: uppercase;
  border-radius: var(--radius-pill);  /* pill — nem radius-sm */
  border: none;
  position: relative;
  overflow: hidden;
  isolation: isolate;
  transition: transform 300ms var(--ease-out-expo),
              box-shadow 300ms var(--ease-out-expo);
}

.btn-primary:hover {
  box-shadow: 0 10px 30px -10px rgba(140, 255, 0, 0.55);  /* neonzöld glow */
}

.btn-primary:active {
  transform: scale(0.96);
  transition-duration: 90ms;
}

/* Nyíl jobbra csúszik hover-re */
.btn-primary .btn-arrow {
  display: inline-block;
  transition: transform 400ms var(--ease-out-expo), margin 400ms var(--ease-out-expo);
  margin-left: 2px;
}
.btn-primary:hover .btn-arrow {
  transform: translateX(6px);
  margin-left: 6px;
}
```

### 10.2 Gomb — másodlagos (outline)

Balról feltöltődő fill animáció hover-re, fekete/fehér invertálással.

```css
.btn-secondary {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  padding: 20px 36px;
  background: transparent;
  color: var(--color-black);
  font-family: var(--font-body);
  font-size: var(--text-base);
  font-weight: 700;
  letter-spacing: var(--tracking-wide);
  text-transform: uppercase;
  border-radius: var(--radius-pill);  /* pill — nem radius-sm */
  border: 1.5px solid var(--color-black);
  position: relative;
  overflow: hidden;
  isolation: isolate;
  transition: color 300ms var(--ease-out-expo);
}

/* Balról feltöltődő fill */
.btn-secondary::before {
  content: "";
  position: absolute;
  inset: 0;
  background-color: var(--color-black);
  transform-origin: left center;
  transform: scaleX(0);
  transition: transform 500ms var(--ease-out-expo);
  z-index: -1;
}
.btn-secondary:hover::before { transform: scaleX(1); }
.btn-secondary:hover { color: var(--color-white); }
.btn-secondary:active { transform: scale(0.96); transition-duration: 90ms; }

/* Dark szekció variáns */
.section--dark .btn-secondary {
  color: var(--color-white);
  border-color: var(--color-white);
}
.section--dark .btn-secondary::before {
  background-color: var(--color-white);
}
.section--dark .btn-secondary:hover {
  color: var(--color-black);
}
```

### 10.3 Kártya

```css
.card {
  background: var(--color-surface);
  border-radius: var(--radius-none);  /* Éles sarkok */
  padding: var(--space-lg);
  border: 1px solid var(--color-border);
}

.section--dark .card {
  background: rgba(255, 255, 255, 0.05);
  border-color: rgba(255, 255, 255, 0.1);
}
```

### 10.4 Elválasztó vonal

```css
.divider {
  width: 100%;
  height: 1px;
  background-color: var(--color-border);
  border: none;
  margin: 0;
}

.section--dark .divider {
  background-color: rgba(255, 255, 255, 0.15);
}
```

### 10.5 Nyíl — link melletti navigációs elem

```css
.arrow {
  display: inline-flex;
  align-items: center;
  font-family: var(--font-body);
  font-size: var(--text-base);
  transition: transform var(--duration-fast) var(--ease-out-expo);
}

.arrow::after {
  content: '→';
  margin-left: var(--space-sm);
  display: inline-block;
  transition: transform var(--duration-base) var(--ease-out-expo);
}

*:hover > .arrow::after,
.arrow:hover::after {
  transform: translateX(6px);
}
```

---

## 11. Navigáció

### 11.1 Karakter

Hamburger alapú, teljes képernyős menü. Az oldal tetején csak a logó és a menü ikon látható. A navigáció megnyitása maga is egy élmény.

### 11.2 Navbar struktúra

```css
.navbar {
  position: fixed;
  top: 0; left: 0; right: 0;
  z-index: 1000;
  padding: 24px var(--container-pad);
  display: flex;
  align-items: center;
  justify-content: space-between;
  mix-blend-mode: difference;  /* Átlátszó, a tartalom fölé illeszkedik */
}

/* Navbar scrollra eltűnik, felfelé scroll-ra visszajön */
.navbar--hidden {
  transform: translateY(-100%);
  transition: transform var(--duration-base) var(--ease-out-expo);
}

.navbar--visible {
  transform: translateY(0);
  transition: transform var(--duration-base) var(--ease-out-expo);
}
```

### 11.3 Teljes képernyős menü

```css
.menu-overlay {
  position: fixed;
  inset: 0;
  z-index: 999;
  background: var(--color-black);
  display: flex;
  flex-direction: column;
  padding: var(--space-2xl) var(--container-pad);
  
  /* Megnyitás animáció */
  clip-path: inset(0 0 100% 0);
  transition: clip-path var(--duration-slow) var(--ease-out-expo);
}

.menu-overlay--open {
  clip-path: inset(0 0 0% 0);
}
```

### 11.4 Menüpontok stílusa

```css
.menu-item {
  font-family: var(--font-display);  /* Fraunces */
  font-size: var(--text-6xl);
  color: var(--color-white);
  line-height: var(--leading-tight);
  border-bottom: 1px solid rgba(255, 255, 255, 0.15);
  padding: var(--space-lg) 0;
  display: flex;
  align-items: center;
  justify-content: space-between;
  opacity: 0;  /* GSAP animálja be */
  transform: translateY(30px);
}

.menu-item:hover {
  color: var(--color-green);
  transition: color var(--duration-fast) var(--ease-out-expo);
}
```

### 11.5 Szubmenü kezelés

A szubmenük a szülő menüpont helyén nyílnak ki — a főmenü listán a szülő elem lecsúszik, és alatta egy második réteg jelenik meg, szintén Fraunces-szal, de kisebb méretben (`--text-3xl`).

---

## 12. Reszponzivitás

### 12.1 Breakpointok

```css
:root {
  --bp-mobile:  480px;
  --bp-tablet:  768px;
  --bp-desktop: 1024px;
  --bp-wide:    1440px;
}
```

### 12.2 Stratégia

**Desktop-first tervezés.** A teljes élmény desktopra optimalizált, mobilon teljes értékű de egyszerűsített változat fut.

### 12.3 Mobilon kikapcsol

- Parallax rétegek — normál scroll veszi át
- Custom kurzor — alapértelmezett böngésző kurzor
- Ambient vonal animációk sebessége és komplexitása csökken

### 12.4 Mobilon megmarad

- Tipográfia (méretileg adaptálva)
- Színrendszer teljes egészében
- Reveal animációk (scroll-triggered megjelenések)
- Fekete-fehér kép + hover szín (touch-ra tap)
- Teljes képernyős menü
- Festék dekoratív elemek

### 12.5 Mobil tipográfia skála

```css
@media (max-width: 768px) {
  .text-hero    { font-size: var(--text-5xl); }
  .text-section { font-size: var(--text-3xl); }
  .container    { padding: 0 var(--container-pad-mobile); }
  --space-xl:   40px;
  --space-2xl:  64px;
  --space-3xl:  80px;
}
```

---

## 13. Ikonok és vizuális elemek

**Ikonok nincsenek.** A vizuális kommunikáció tipográfiával, vonalakkal és képekkel történik.

**Nyilak** (`→`, `↗`) navigációs elemeknél és linkeknél jelennek meg — karakterként, nem ikonként.

**Festék elemek** SVG textúraként, maximum 2-3 ponton az oldalon, háttér rétegen.

**Vonalelemek** — SVG alapú, a brand vizuális kézjegye.

---

## 14. Hozzáférhetőség

A prémium esztétika és az akadálymentesség nem zárja ki egymást.

- Minden animáció tiszteletben tartja a `prefers-reduced-motion` médialekérdezést — mozgás helyett egyszerű fade-in kerül
- Kontrasztarányok: fehér háttéren fekete szöveg és piros szöveg WCAG AA-t teljesít
- A custom kurzor nem zavarja a screen readereket
- A teljes képernyős menü `aria-expanded`, `aria-label` és focus trap implementációval

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## 15. Gyors referencia — Token összefoglaló

```css
/* SZÍNEK */
--color-white:   #FFFFFF
--color-black:   #000000
--color-red:     #DA0303
--color-green:   #8CFF00
--color-surface: #F4F4F4
--color-muted:   #A0A0A0
--color-border:  #E0E0E0

/* FONTOK */
--font-display:   'Fraunces'
--font-body:      'Wix Madefor Display'
--font-signature: 'Kranky'

/* SARKOK */
--radius-none:  0px
--radius-sm:    4px
--radius-pill:  999px

/* ANIMÁCIÓ */
--ease-out-expo: cubic-bezier(0.16, 1, 0.3, 1)
--ease-out-quad: cubic-bezier(0.25, 0.46, 0.45, 0.94)
--ease-in-out:   cubic-bezier(0.76, 0, 0.24, 1)
--duration-fast:    200ms
--duration-base:    400ms
--duration-slow:    700ms
--duration-slower:  1200ms
--duration-slowest: 1800ms
--duration-crawl:   2800ms
--duration-glacial: 4500ms

/* GRID */
--grid-columns:  12
--grid-gutter:   24px
--container-max: 1440px

/* SPACING */
--space-xs:  4px
--space-sm:  8px
--space-md:  16px
--space-lg:  32px
--space-xl:  64px
--space-2xl: 96px
--space-3xl: 128px
```

---

*LineiQ Design Language — v1.1*
*Frissítve: 2026. május — szinkronizálva a globals.css és styleguide aktuális állapotával*
