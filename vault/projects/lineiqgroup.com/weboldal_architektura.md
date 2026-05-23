# LineiQ — Weboldal Architektúra
*Kidolgozva: 2026. május 20. | Grill session alapján*
*Kapcsolódik: [[home]], [[wiki/lineiq_fundamentum]], [[wiki/vallalati_kultura]]*

---

## 1. Domain struktúra

| Domain | Szerepkör |
|---|---|
| `lineiqgroup.com` | Főoldal — publikus ügynökségi site + portálok |
| `academy.lineiqgroup.com` | LineiQ Academy — önálló kurzusplatform |

---

## 2. Navigáció

```
Főoldal  ·  Munkáink  ·  Mit nyújtunk?  ·  Rólunk  ·  Kapcsolat  ·  Academy
```

Az Academy a navigáció végén szerepel — jelen van, de nem a fókuszpont. A Client Portal és az Application Center nem kerül a navigációba — footerből érhetők el, nem indexeltek.

---

## 3. Oldalstruktúra

### 3.1 Főoldal

Az egyetlen oldal, amit mindenki lát. Egyetlen feladat: brand pozicionálás és konverzió.

**Szekciók sorrendben:**
1. **Hero** — "Forget being ordinary / Felejtsd el az átlagost" + CTA
2. **Mi vagyunk** — két-három mondat, nem több. A LineiQ lényege.
3. **Portfólió előnézet** — 2-3 kiemelkedő munka, link a Munkáinkra
4. **Hogyan dolgozunk** — fázis-áttekintés, link a Mit nyújtunk?-ra
5. **Manifesto / gondolkodásmód** — "The algorithm got cheap. Taste didn't." + három elv teaser
6. **CTA blokk** — "Kezdjük el"

### 3.2 Munkáink

Portfólió oldal interaktív case study-kkal. Nem egyszerű képgaléria — minden munka önálló történet.

### 3.3 Mit nyújtunk?

A LineiQ egy csomagot kínál, nem à la carte szolgáltatásokat — az oldal ezt tükrözi. Nem lista, hanem folyamatleírás: setup fázis, retainer fázis, mi van bennük és miért működik. CTA a lap végén.

### 3.4 Rólunk

Hub oldal. Kristóf és Áron bemutatása organikusan beleépítve a szövegbe, nem külön csapatblokk.

Az oldal alján két nagy kártya, mindkettő fotóval és rövid szöveggel, saját aloldalra mutatva:

**→ Akikre felnézünk**
Személyes kártyák azokról az emberekről, akik meghatározták a LineiQ gondolkodásmódját. Nem életrajz, nem idézet — hanem egy mondat arról, mit jelent az adott személy a LineiQ munkájában.
- Ray Dalio → a vállalkozás rendszerében és kultúrájában nyilvánul meg
- Sabri Suby → marketingszemléletünkben
- Lista bővül (végleges lista még nem kész)

**→ Elveink és kultúránk**
Az `Elveink` oldal elsősorban potenciális ügyfeleknek szól — megmutatja, mit jelent velünk dolgozni — de a belső csapat gondolkodásmódját is tükrözi. Tartalmi alap: [[wiki/vallalati_kultura]]. A weboldal egy kuráltabb, rövidebb verziót mutat, nem az operatív dokumentumot.

### 3.5 Kapcsolat

Nem generikus kontakt form. Kurált intake folyamat — aki idejut, már döntött.
- Kötelező mező: cégnév (lehetővé teszi a vállalkozás előzetes elemzését az első hívás előtt)
- Többi mező: Áronnal egyeztetni
- A cél: elköteleződést kér a jelentkezőtől is, nem csak email-cím megadását
- Megerősítő oldal a végén: következő lépés és válaszidő

---

## 4. Nem indexelt felületek (footer linkek)

### 4.1 Client Portal
Kizárólag aktív ügyfeleknek. Közvetlen linket kapnak, nem publikusan elérhető.
- Ügyfél látja: pénzügyi adatok, hirdetési teljesítmény, számlák, riportok
- A rendszer teremt bizalmat — az ügyfél bármikor megnézheti a számokat

Áron ötlete (nyílt regisztráció tartalommegosztással) **nem kerül implementálásra** — a portal exkluzivitása a prémium pozicionálás része.

### 4.2 Application Center
Állásjelentkezőknek. Közvetlen linket kapnak azok, akikkel felvételi folyamatot indítunk.
- Személyiségtesztek
- Interjúfelvételek és AI-alapú értékelés
- Jelentkező adatai és eredményei backend rendszerben

---

## 5. Admin panel

Egységes belső felület Kristóf és Áron számára. Szerepkör alapú hozzáférés, három divízió:

| Divízió | Tartalom |
|---|---|
| **Clients** | Ügyfél adatok, portál hozzáférések, riportok |
| **Applicants** | Jelentkezők, teszteredmények, interjú értékelések |
| **Academy** | Kurzusok kezelése, előfizetők, tartalom |

---

## 6. Academy (academy.lineiqgroup.com)

Önálló Next.js alkalmazás, azonos design rendszerrel.

**Mit kínál:** LineiQ saját kurzusai — marketing, AI fejlesztés, sales és egyéb területek. Célcsoport: vállalkozók, leendő vállalkozók, szakmai fejlődést kereső emberek.

**Tartalom-előállítás módszertana:**
1. Mély kutatás AI research és web crawling segítségével
2. NotebookLM-ben anyagszintézis (a világ legjobb gondolkodóinak anyagaiból)
3. MCP-vel elemzés és több ezer szavas dokumentumok
4. Belső elsajátítás és alkalmazás
5. Kurzus létrehozása a megtanult anyagból

Ez különbözteti meg az átlagos "összepakolt YouTube-videós" kurzusoktól.

**Megjegyzés:** A Kova (háromszög modell jobb sarka) B2B kurzusépítő platform — teljesen más, nem keveredik az Academy-val.

---

## 7. Technikai architektúra

| Elem | Döntés |
|---|---|
| **Framework** | Next.js App Router |
| **Animáció** | GSAP + ScrollTrigger, Lenis |
| **Auth** | Supabase Auth (mindkét app) |
| **Fizetés** | Stripe (Academy) |
| **Struktúra** | Két Next.js app, közös design token rendszer |
| **Design tokenek** | Meglévő — `weboldal.md` tartalmazza |

---

## 8. Nyitott kérdések

- [ ] Kapcsolat form pontos mezői — Áronnal egyeztetni
- [ ] Akikre felnézünk teljes lista (Dalio és Suby megerősítve, több személy TBD)
- [ ] Client Portal és Application Center auth flow részletei
- [ ] Academy kurzus kategóriák véglegesítése
- [ ] lineiqgroup.com vs lineiq.hu domain döntés véglegesítése

---

*Következő lépés: weboldal oldaltérkép véglegesítése Áronnal, Kapcsolat form mezők meghatározása*
