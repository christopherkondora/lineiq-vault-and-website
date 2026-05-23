# AI Keresőoptimalizálás — GEO és AEO

Az AI keresők (ChatGPT, Perplexity, Google AI Overviews, Microsoft Copilot, Gemini) 2026-ra a keresési viselkedés integráns részévé váltak. A termékkeresések 37%-a indul AI felületen. Az USA-ban a felnőttek 31%-a rendszeresen használ generatív AI keresőt. Ha egy brand nem jelenik meg ezekben a rendszerekben, a fele piacot nem éri el.

---

## A paradigmaváltás számokban

| Mutató | Érték | Forrás |
|---|---|---|
| AI Overviews CTR hatás | −61% (1.76% → 0.61%) | Seer Interactive |
| Zero-click arány | 60% stabil | SparkToro / Datos |
| ChatGPT heti aktív felhasználó | 900 millió | OpenAI 2026 |
| Termékkereső AI-n indul | 37% | SparkToro |
| AI-citált brand organikus kattintás | +35% a nem idézettekhez képest | Seer Interactive |
| AI-referrált forgalom konverziója | 3× magasabb hagyományos organikusnál | — |
| Középső pozíció (5. hely) GEO nyerése | +115% láthatóság | Princeton GEO study |

**Kritikus felismerés:** Az AI-citált brandek 35%-kal több organikus kattintást kapnak, mint a nem idézett versenytársaik — tehát az AI citáció nem helyettesíti a kattintást, hanem megnöveli.

---

## GEO vs AEO — a különbség

**GEO (Generative Engine Optimization):** Az AI-modellek (ChatGPT, Perplexity, Claude, Gemini) tartalmát szintetizálják és hivatkoznak forrásokra. A GEO célja: az AI idézze a brandünket vagy tartalminkat, amikor a témánkba vágó kérdést kapnak.

**AEO (Answer Engine Optimization):** A Google AI Overviews és a hagyományos featured snippet-ek. Az AEO célja: a Google AI blokk megjelenjen a mi tartalmunkból, vagy a featured snippet mi legyünk.

**A kettő nem ugyanaz, de egymást erősíti.** A jó GEO tartalom általában jó AEO-t is eredményez — és mindkettőnek alapja a hagyományos SEO (technikai alap, tekintély, E-E-A-T).

---

## Hogyan hivatkoznak az AI rendszerek? — Platform-specifikus adatok

A különböző AI platformoknak precízen mért citálási mintázataik vannak — az ügynökségi stratégia ezt vegye figyelembe:

| Platform | Top citált forrás #1 | #2 | #3 |
|---|---|---|---|
| **ChatGPT Search** | Wikipedia (47.9%) | Reddit (11.3%) | Forbes (6.8%) |
| **Google AI Overviews** | Reddit (21%) | YouTube (18.8%) | Quora (14.3%) |
| **Perplexity AI** | Reddit (46.7%) | Gartner (7%) | technikai jelentések |
| **LinkedIn** | B2B-ben #1 citációs forrás 2026-ban | | |

**Amit ez jelent:** A Reddit jelenléte (iparági szakmai subredditek, Q&A formátum), LinkedIn cikkek és YouTube tartalom nem csak közösségi média stratégia — ezek a legfontosabb AI citáció-forrásplatformok. A brand ott legyen, ahonnan az AI citál.

**ChatGPT technikai részlet:** A ChatGPT két botot futtat egyszerre — a `GPTBot` az alap modell tanítására (ez tiltható robots.txt-ben), az `OAI-SearchBot` pedig a valós idejű keresési funkcióhoz indexel (ezt engedélyezni kell).

Ami közös minden platformon: **tekintély és strukturált tartalom** a hivatkozás feltétele.

---

## A GEO/AEO implementáció lépései

### 1. Struktúrált adatok (Schema Markup) — kötelező alapinfrastruktúra

Schema markup nélkül az AI-motor nehezebben érti meg az oldal identitását, tartalmát és tekintélyét. Schema markup implementálása 67%-kal javítja az LLM-ek általi megjelenési valószínűséget.

**Kötelező schema típusok:**
- `Organization` — cég neve, URL, logo, közösségi média profilok, leírás
- `Person` — csapattagok, szerzők, szakértők
- `Article` / `BlogPosting` — minden tartalom oldalon
- `FAQPage` — kérdés-válasz formátumú tartalom
- `HowTo` — folyamatok, útmutatók
- `Service` / `Product` — ajánlatok, szolgáltatások
- `BreadcrumbList` — site struktúra jelzése

**Validálás:** Google Rich Results Test, Schema.org Markup Validator.

### 2. Direktválasz tartalom — Answer Capsules

Az AI rendszerek a szöveg elejéről ragadják meg a választ. Ha az első bekezdés közvetlenül, tömören megválaszolja a kérdést, az AI szó szerint vagy összefoglalva idézi.

**Princeton GEO keretrendszer** — bizonyított láthatóság-növelő taktikák:
- Forráshivatkozások beépítése: **+40% citációs láthatóság**
- Statisztikák és verifikálható számok: **+37% citációs láthatóság**
- Nevesített szakértői idézetek: **+30% citációs láthatóság**
- Tekintélyelvű, "wiki-szerű" hangvétel: **+10-20% citációs láthatóság**

**Answer Capsule szabály:** minden H2 fejezet után egy 50-60 szavas, tényalapú összefoglaló, amely közvetlenül megválaszolja a szándékot. Ez a szakasz a legtöbbet idézett rész.

**Optimális szekcióhossz:** 120-180 szó — a rövidebb (<50 szó) szakaszok citációs esélye jelentősen kisebb.

### 3. Faktűrűség (Fact Density) — számokon alapuló hitelesség

Az AI-modellek preferálják az ellenőrizhető állításokat, számokat, hivatkozásokat. Az optimális arány: **1 tény / 80 szó** (nem 150-200 szó — a NotebookLM research pontosabb adatot hozott).

**Fan-out optimalizálás:** Az AI a fő kérdést alkérdésekre bontja (pl. árak, specifikációk, összehasonlítások). Ha ezek az adatok hiányoznak az oldalról — összehasonlító táblázatok, konkrét számok — az oldal kiesik az idézési körből.

### 4. Hiteles forrásokra való hivatkozás

Saját tartalmakban hivatkozni más hiteles forrásokra (iparági tanulmányok, kormányzati adatok, neves kutatások) jelzi az AI rendszereknek, hogy a tartalom jól kutatott és megbízható.

### 5. Entity-alapú tartalom — nem kulcsszó, hanem entitás

Az AI-k entitásokra gondolkodnak, nem kulcsszavakra. Az entitás egy fogalom, amelyet az AI "ismer" — cégek, személyek, helyszínek, fogalmak. Ha a brand entitásként szerepel a weboldalon (Organization schema, Wikipedia-jelenlét, konzisztens NAP adatok), az AI könnyebben hivatkozza.

**LineiQ specifikuma:** az Organization schema, a csapattagok Person schema-ja és a brand konzisztens jelenléte a weboldalon és külső platformokon (LinkedIn, Google Business Profile) kritikus az entitás-kialakításhoz.

---

## AI Overviews — a Google-specifikus szabályok

Google AI Overviews 2024 végén globálisan bevezetett, 2025-ben agresszívan bővített funkció. A megjelenés feltételei:

- **Tekintélyjelzők:** magas DA, E-E-A-T jelek, releváns backlink-profil
- **Tartalom formátuma:** listás, lépéses, FAQ-szerű tartalmak nagyobb eséllyel kerülnek be
- **Friss tartalom:** AI Overviews preferálja a frissen frissített, aktuális tartalmat
- **Hossz:** sem túl rövid, sem túl hosszú — a közepes hosszú (800-1500 szó), jól struktúrált cikkek teljesítenek legjobban

---

## Amire AI nem optimalizálható

Az AI-optimalizálás és a brandépítés szimbiózisa: az AI-k nem idéznek ismeretlen brandeket. A legjobb GEO stratégia az erős brand kiépítése — direkt keresések, közösségi visszahivatkozások, iparági jelenlét. A brand a GEO alap.

**Rand Fishkin (SparkToro) fogalmazása:** "Az igazi SEO 2026-ban brandépítés. Akit a piacod ismer, azt az AI is ismeri."

---

## Mit jelent ez a LineiQ számára

LineiQ weboldalán induláskor kötelező minimum:
- Organization + Person schema minden oldalon
- FAQPage schema a szolgáltatás oldalakon
- Direktválasz első bekezdések minden tartalmon
- About oldal: csapattagok részletes bemutatkozásával (E-E-A-T + Person entity)
- Konzisztens brand megjelenés: LinkedIn, Google Business Profile, esetleg Clutch.co (ügynökség directory)

Ügyféloldalak számára az AI search audit legyen része az alap setup csomagnak.
