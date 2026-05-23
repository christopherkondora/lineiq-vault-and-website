# PRD — LineiQ Group Website

Status: ready-for-agent
Created: 2026-05-21

---

## Problem Statement

A LineiQ ügynökség jelenlegi weboldala egy single-page alkalmazás, angol nyelvű navigációval és anchor-alapú lapozással. Nem tükrözi a tervezett struktúrát: nincs önálló portfólió oldal, nincs szolgáltatásbemutatás, nincs „Rólunk" szekció. Hiányoznak az autentikált rendszerek (Client Portal, Application Center, Admin Panel). A navigáció nem tartalmazza az Academy linket. Az oldal nem alkalmas az ügynökség valódi bemutatására, az ügyfelek kezelésére vagy a felvételi folyamat lebonyolítására.

---

## Solution

A weboldal átépítése multi-page Next.js App Router alkalmazásra, teljesen magyar nyelven, a meglévő design rendszer megtartásával. Az oldalhoz három autentikált rendszer kapcsolódik: Client Portal (aktív ügyfeleknek), Application Center (állásjelentkezőknek) és egy egységes Admin Panel. Az Academy önálló subdomainre kerül (külön PRD tárgya). A publikus oldal egyetlen feladatot lát el jól: prémium brand pozicionálás és konverzió.

---

## User Stories

### Látogató (potenciális ügyfél)

1. Mint látogató, szeretnék egy erős, emlékezetes főoldalt látni, hogy azonnal megértsem, ki a LineiQ és miben különbözik a többi ügynökségtől.
2. Mint látogató, szeretném látni a LineiQ korábbi munkáit részletesen kidolgozott case study-kban, hogy eldönthessem, megfelelő-e a minőségi szint a projektemhez.
3. Mint látogató, szeretném megérteni, hogyan dolgozik a LineiQ — setup fázis, retainer fázis — és miért működik ez a megközelítés, hogy informált döntést hozhassak.
4. Mint látogató, szeretném megismerni az alapítókat és a csapatot emberi, nem önéletrajzi formában, hogy kapcsolódni tudjak hozzájuk.
5. Mint látogató, szeretném elolvasni a LineiQ elveit és kultúráját, hogy megértsem, milyen partner lesznek számomra.
6. Mint látogató, szeretném látni, kik inspirálják a LineiQ-t, és miért, hogy képet kapjak a gondolkodásmódjukról.
7. Mint látogató, szeretnék kapcsolatba lépni a LineiQ-val egy értelmes, kurált formán keresztül — nem generikus email-küldőn.
8. Mint látogató, szeretném, ha a Kapcsolat oldalon egyértelmű lenne a következő lépés és a várható válaszidő.
9. Mint látogató, szeretnék az Academy-re navigálni a főoldal navigációjából.
10. Mint látogató, szeretném, ha az oldal mobilon is tökéletesen működne, animációkkal és teljesítménnyel egyaránt.
11. Mint látogató, szeretném, ha az oldalon minden szöveg magyar lenne, a vizuális identitás és hangnem következetes maradna.

### Ügyfél (aktív partner)

12. Mint aktív ügyfél, szeretnék belépni egy zárt portálba, ahol látom a havi riportjaimat, hirdetési teljesítményemet és számláimat.
13. Mint aktív ügyfél, szeretném, hogy a portál hozzáférésem közvetlen linken keresztül legyen meghívva — ne publikusan regisztrálható felületen.
14. Mint aktív ügyfél, szeretném, hogy a portálon belül minden adat valós időben elérhető legyen, ne kérjem le külön.
15. Mint aktív ügyfél, szeretném, hogy a portál ugyanolyan vizuális minőséget képviseljen, mint a főoldal.

### Állásjelentkező

16. Mint állásjelentkező, szeretném kitölteni a személyiségtesztet az Application Centeren belül, hogy megmutathassam a gondolkodásmódomat.
17. Mint állásjelentkező, szeretném elvégezni az interjú-feladatokat a rendszeren belül, hogy a folyamat strukturált és egyértelmű legyen.
18. Mint állásjelentkező, szeretnék visszajelzést kapni a folyamat lépéseiről, hogy ne maradjak bizonytalanságban.
19. Mint állásjelentkező, szeretném, hogy a meghívó linken keresztül egyszerűen beléphessek, regisztráció nélkül is.

### Adminisztrátor (Kristóf / Áron)

20. Mint adminisztrátor, szeretnék egyetlen belépési ponton keresztül hozzáférni az összes rendszerhez: ügyfelek, jelentkezők, Academy tartalom.
21. Mint adminisztrátor, szeretném látni az összes jelentkező adatát, teszteredményét és AI értékelését egy helyen, hogy összehasonlítható legyen.
22. Mint adminisztrátor, szeretném manuálisan hozzáadni a saját értékelésemet a jelentkezőhöz, súlyozva az AI értékeléshez képest.
23. Mint adminisztrátor, szeretném meghívni az ügyfeleket a portálba egyedi linken keresztül, nem publikus regisztrációval.
24. Mint adminisztrátor, szeretném meghívni a jelentkezőket az Application Centerbe egyedi linken keresztül.
25. Mint adminisztrátor, szeretném elérni az ügyfél pénzügyi és hirdetési adatait, és azt, amit az ügyfél lát a portálján.
26. Mint adminisztrátor, szeretném az admin panelen belül divíziónként szűrni: Clients, Applicants, Academy.

---

## Implementation Decisions

### Oldalstruktúra és routing

A jelenlegi single-page architektúra átalakul multi-page Next.js App Router alkalmazásra. Minden publikus oldal önálló route-ot kap. Az autentikált felületek route groupba kerülnek, Supabase Auth middleware-rel védve.

Navigáció: `Főoldal · Munkáink · Mit nyújtunk? · Rólunk · Kapcsolat · Academy`

Az Academy link külső navigáció: `academy.lineiqgroup.com` — a jelenlegi alkalmazáson kívül esik.

A Client Portal és az Application Center nem kerül a navigációba. A footerből érhetők el, de nincsenek indexelve (robots.txt, noindex meta tag).

### Meglévő komponensek kezelése

A `Navbar` komponens átalakul: anchor linkek helyett Next.js `Link` komponenseket kap, a menü elemek a fenti navigációra frissülnek, magyarul. A hamburger overlay animáció megmarad.

A `Hero`, `Manifesto`, `Work`, `Services`, `Contact`, `Footer` komponensek a főoldalon maradnak, de:
- `Services` szekció összevonható a `Manifesto`-val vagy eltávolítható — a szolgáltatások önálló `Mit nyújtunk?` oldalt kapnak
- `Contact` szekció megmarad a főoldalon CTA-ként, de az érdemi intake form a `/kapcsolat` oldalon él
- `Footer` kiegészül a portal és application center linkekkel

### Főoldal struktúra

1. Hero — "Forget being ordinary / Felejtsd el az átlagost" + CTA
2. Rövid bemutatkozás — két-három mondat
3. Portfólió előnézet — 2-3 kiemelt munka, link a Munkáinkra
4. Hogyan dolgozunk — fázis-áttekintés, link a Mit nyújtunk?-ra
5. Manifesto teaser — "The algorithm got cheap. Taste didn't." + három elv
6. CTA blokk

### MunkáinkPage — portfólió

Interaktív case study oldal. Minden munka önálló entry: projekt neve, ügyfél iparág, scope, vizuális anyag, eredmény. A case study-k Supabase-ben tárolódnak, nem hardcodeolva. Az oldal szűrhető kategóriánként (brand, web, marketing).

### MitNyujtunkPage — szolgáltatások

Nem lista, hanem folyamat. Setup fázis részletezése, retainer fázis részletezése — mindkettő vizuálisan felépítve (timeline vagy fázisos elrendezés). A lap logikával van alátámasztva: miért működik a csomag-modell, miért hat hónap a minimum. CTA a lap végén.

### RolunkPage — hub

Bevezető szöveg, Kristóf és Áron organikusan beleépítve. Alul két nagy kártya, fotóval és rövid szöveggel, önálló aloldalra mutatva:
- **Elveink és kultúránk** — a `vallalati_kultura.md` alapján, kurált, ügyfélközpontú verzió
- **Akikre felnézünk** — személyes kártyák (Dalio, Suby + további személyek), minden kártyán: kép, ki ő, és mi a kapcsolata a LineiQ munkájával

### KapcsolatPage — intake form

Lépéses form, nem generikus kapcsolatfelvétel. Kötelező mező: cégnév. A további mezők Áronnal egyeztetendők — a form state machine-t úgy kell megépíteni, hogy a lépések és mezők konfigurálhatók legyenek (ne legyen hardcoded). A folyamat végén megerősítő oldal: következő lépés és válaszidő kommunikálva. A form submission Supabase-be menti az adatokat, email értesítést küld az adminnak.

### AuthModule — Supabase Auth

Egységes auth wrapper, amit a Client Portal, Application Center és Admin Panel egyaránt használ. Meghívó alapú regisztráció: felhasználók nem tudnak maguktól regisztrálni, csak email meghívón keresztül. Szerepkörök: `client`, `applicant`, `admin`. A middleware minden védett route-on ellenőrzi a szerepkört.

### ClientPortalModule

Autentikált ügyfél dashboard. Az ügyfél látja: havi riportok, hirdetési teljesítmény (API integráció Meta Ads / Google Ads), számlák. Az adatok Supabase-ben tárolódnak, a hirdetési adatok szinkronizálódnak. Az admin hozzáférhet minden ügyfél nézetéhez.

### ApplicationCenterModule

ATS rendszer állásjelentkezőknek. Lépések: személyiségteszt (külső validált eszköz integrálva, vagy saját kérdőív) → interjú feladatok (videó vagy szöveges) → AI értékelés (API hívás) → admin értékelés. Minden adat Supabase-ben: teszteredmények, interjú leiratok, AI score, adminok manuális értékelése. Ha az emberi és AI értékelés szignifikánsan eltér, a rendszer jelöli vizsgálati pontként.

### AdminPanelModule

Egységes admin, három divízió: Clients, Applicants, Academy. Szerepkör alapú hozzáférés: Kristóf és Áron mindháromhoz fér. A divíziók között tab navigáció. Minden divízión belül lista nézet, kereső, szűrő és egyedi record nézet.

### Design rendszer folytonossága

A meglévő CSS Custom Properties változatlanul maradnak. Az összes új oldal ugyanazokat a tokeneket használja. Az animációs rendszer (GSAP + ScrollTrigger + Lenis) megmarad, az új oldalak ugyanezt a mintát követik: `useEffect` hook, `typeof window !== 'undefined'` guard, `prefers-reduced-motion` tiszteletben tartva. Parallax és custom cursor mobilon kikapcsol.

---

## Testing Decisions

**Mi tesz egy tesztet jóvá:** Kizárólag külső viselkedést tesztelünk, nem implementációs részleteket. Egy teszt akkor értékes, ha megakadályoz egy regressziót, amit a TypeScript nem fog el.

### Tesztelendő modulok

**IntakeFormStateMachine**
A legkritikusabb tesztelendő modul. A form state machine-t izoláltan kell tesztelni: lépések közötti átmenetek, validáció (pl. üres cégnév megakadályozza a továbblépést), helyes befejező állapot elérése. UI nélkül, tiszta függvényként tesztelve.

**AuthGate / middleware**
Route protection logika: védett route-on autentikált felhasználó átjut, nem autentikált visszairányítódik a login oldalra, nem megfelelő szerepkörű felhasználó 403-at kap. Supabase Auth mock-kal tesztelve.

**CaseStudy data layer**
A case study lekérdezés és adat-transzformáció tesztelve: helyes adat esetén a várt shape-et adja vissza, hiányzó mezők esetén graceful fallback. UI render nélkül, a data fetching logika önállóan.

**Intake form submission**
Form adat Supabase-be mentése: helyes payload-dal a write sikeres, kötelező mező hiányában a write nem hívódik meg. Supabase client mock-kal.

### Prior art

A projektben jelenleg nincs tesztinfrastruktúra. A teszteket Vitest-tel kell bevezetni — a Next.js projekt mellé, a `web/` mappán belül. Az első tesztek egyben a tesztinfrastruktúra alapját is lefektetik.

---

## Out of Scope

- **LineiQ Academy** (`academy.lineiqgroup.com`) — önálló Next.js alkalmazás, külön PRD tárgya. Supabase Auth és Stripe integráció szükséges, de ez a PRD nem fedi.
- **Klient SaaS** — teljesen különálló termék, más célközönség, nincs kapcsolat ezzel a projekttel.
- **Pabau adaptáció** — szintén különálló projekt.
- **Kapcsolat form pontos mezői** (Áron + Kristóf egyeztetésétől függ) — az IntakeFormStateMachine konfigurálhatóra van tervezve, de a tényleges mezők véglegesítése külön döntés.
- **Akikre felnézünk teljes lista** — Dalio és Suby megerősítve, a teljes lista még nem kész.
- **Hirdetési API integráció** (Meta Ads, Google Ads) a Client Portalban — az adatstruktúra és a Supabase schema megépül, de az API szinkronizáció külön fázis.
- **SEO, analytics beállítás** — következő fázis.

---

## Further Notes

A `Manifesto` komponens az egyik legjobb meglévő elem — ne legyen megbolygatva a refaktor során. A homepage-en teaser szerepet tölt be, az `Elveink` aloldal a mélység.

A Client Portal exkluzivitása tudatos brandépítési döntés. Nyílt regisztrációs modell (Áron eredeti ötlete) el lett vetve — a portal nem tartalom-megosztó platform, hanem zárt ügyfél munkakörnyezet.

Az Application Center AI értékelési logikájában: ha az emberi és AI értékelés szignifikánsan eltér, a rendszer ezt vizsgálati pontként jelöli. A végső döntés mindig emberi döntés — ezt az UX-nek egyértelműen kommunikálnia kell az admin felületen.

Az oldal teljesen magyar nyelvű — az egyetlen kivétel a Kranky betűtípussal szedett, maximum egy szó vagy rövid mondat angol szignatura elemek (design system szabály).
