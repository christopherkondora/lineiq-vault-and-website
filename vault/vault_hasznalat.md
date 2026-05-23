# Hogyan működik ez a vault

Ez a fájl elmagyarázza, hogy a LineiQ vault hogyan működik, hogyan kell használni, és hogyan növekszik magától. Olvasd el egyszer alaposan, utána már csak a slash parancsokat kell fejben tartanod.

---

## Az alapgondolat

Képzeld el úgy, hogy ez egy élő dokumentum-gyűjtemény, ami Claude hosszú távú memóriájaként működik. Claude alapból amnéziás — minden egyes session után elfelejt mindent. Ez a vault megoldja ezt a problémát: minden fontos kontextus, döntés, brand hangnem és projekt-előzmény itt tárolódik, és Claude minden munkamenet elején be tudja olvasni.

A lényeg az, hogy te nem emlékezteted Claude-ot minden alkalommal, ki vagy, mi a LineiQ, mi a projekt, hol tartotok — hanem Claude maga olvassa be ezeket az információkat a vault-ból. Ez azt jelenti, hogy minél gazdagabb a vault, annál intelligensebben és kontextusban tud működni Claude.

A vault két részből áll: amit te írsz bele (nyers anyagok, ötletek, projekt adatok), és amit Claude ír bele (szintetizált összefoglalók, session naplók, wiki oldalak). Ez a kettő együtt alkot egy élő tudásbázist.

---

## A mappastruktúra — mi hol van és miért

### `wiki/`

Ez Claude "saját" területe. Ide kerülnek a szintetizált, strukturált, hivatkozható dokumentumok. Ha valami már feldolgozott, rendszerezett tudás, az ide tartozik. A wiki fájlokat Claude írja és frissíti — te általában nem szerkeszted kézzel, hanem Claude-dal kéred, hogy frissítse.

Jelenleg ezek találhatók itt:

- `lineiq_fundamentum.md` — Ki a LineiQ, mi a háromszög modell, kik az alapítók, mik a mérföldkövek
- `design_language.md` — A teljes vizuális rendszer CSS tokenekkel, animációs szabályokkal, komponensekkel
- `service_delivery.md` — Setup fázis, retainer, árazás, checkpoint rendszer, ügyfélkezelés
- `vallalati_kultura.md` — Döntéshozatal, hibakultúra, csapatépítés, alapelvek
- `notebooklm_rendszer.md` — Hogyan működik a NotebookLM CLI integráció, telepítési állapot
- `claude_obsidian_elemzes.md` — 10 YouTube videó elemzése, Karpathy-módszer, agency workflow ajánlások

### `raw/`

Ez a te területed. Ide kerül minden nyers, feldolgozatlan anyag: hangfelvétel-összefoglalók, webről klippelt cikkek, spontán ötletek, diktált gondolatok, meeting jegyzetek. Claude nem szerkeszti ezt a mappát, csak olvassa. Az ide kerülő tartalmakat a `/ingest` paranccsal lehet feldolgoztatni — Claude beolvassa és szintetizált formában átírja a wiki-be.

Jelenleg az `ideas/` almappában vannak nyers ötletek: a felvételi algoritmus, a kliens portal vízió, és a tanfolyam platform elképzelése.

### `projects/`

Minden aktív projekt saját almappában él. A projekt mappa tartalma projekt-specifikus kontextus — nem általános tudás, hanem az adott projekt állapota, döntései, deliverable-jei.

Az `ugyfelek/_template/` mappa egy sablont tartalmaz, amit minden új ügyfelesnél le kell másolni és kitölteni.

### `sessions/`

Ez az automatikus memória szíve. Minden Claude session végén egy összefoglaló kerül ide, dátummal és témával a névben (például `2026-05-17_vault-optimalizalas.md`). Legközelebb, amikor megnyitod Claude Code-ot és dolgozni kezdesz, Claude elolvassa a legutóbbi session összefoglalót, és tudni fogja, hol tartotok, mi volt az utolsó lépés, mi a következő feladat.

Ha te valamit elfelejtenél, elég megnézni a sessions mappát — ott van minden munkamenet lenyomata.

### `goals/`

Stratégiai célok negyedéves bontásban. Jelenleg a `2026.md` tartalmazza a Q3-as cégalapítást és első ügyfeleket, a Q4-es SaaS bevezetést, és a 2027-es Miért? brand indítást.

### `home.md`

Ez a vault belépési pontja Claude számára. Amikor Claude Code megnyílik ebben a projektben, a `CLAUDE.md` fájlt olvassa be — ami nálunk a `home.md`. Ez mondja meg Claude-nak, ki a LineiQ, mi a vault szerepe, milyen szabályok vonatkoznak rá, és milyen slash parancsokat ismer. Ha valami alapvető dolgot meg akarsz változtatni abban, ahogy Claude viselkedik, ide kell nyúlni.

### `index.md`

Gyors referencia-lap minden fontos fogalomhoz, személyhez, számhoz. Ha valaki rákérdez arra, hogy mi a setup díj, ki Áron, mi a brand szín — az `index.md` az a hely, ahol minden röviden megtalálható, hivatkozásokkal a részletes dokumentumokhoz.

### `hot.md`

Az aktuális fókusz és az utolsó munkamenet legfontosabb kontextusa egy-két bekezdésben. Ez a leggyorsabb tájékozódási pont — ha Claude-ot bedobod egy új sessionbe és azt mondod "folytasd", a `hot.md` adja a közvetlen kontextust.

### `log.md`

Időrendi napló. Ide kerülnek a gyors bejegyzések, döntések, megfigyelések — `/log` paranccsal.

---

## Hogyan növekszik automatikusan

A vault növekedése két féle módon történik, és ez a kettő együtt adja az "önfejlesztő" karaktert.

**Az első mód: te dobálsz bele anyagot, Claude feldolgozza.** Például rögzítesz egy ötletet hangfelvételen, az átírását bemásolod a `raw/ideas/` mappába, aztán kiadod a `/ingest` parancsot. Claude beolvassa, szintetizálja, és egy strukturált wiki oldalt ír belőle. Ez az összefoglaló aztán már hivatkozható, kereshető, és Claude a jövőben automatikusan felhasználja a kontextushoz.

**A második mód: Claude maga frissíti a vault-ot munka közben.** Minden session végén session összefoglalót ír a `sessions/` mappába. Ha egy projekt előrehalad, frissíti a projekt kontextus fájlját. Ha egy döntés születik, beírja a megfelelő helyre. Ha valami megváltozik a LineiQ stratégiájában, és megkéred, hogy frissítse a wiki-t, frissíti.

Az eredmény az, hogy minél többet dolgozol Claude-dal, annál gazdagabb lesz a vault, és annál jobban fogja érteni a kontextust a következő sessionben. Ez a compounding hatás — a tudás nem veszik el, hanem halmozódik.

---

## A slash parancsok

Ezek nem beépített Claude Code funkciók, hanem utasítás-konvenciók, amikre Claude megtanult reagálni a `home.md` alapján. Amikor begépeled őket, Claude tudja, mit kell csinálnia.

### `/ingest`

Ez a legfontosabb parancs. Azt mondja Claude-nak: "Nézd meg a `raw/` mappa tartalmát, és dolgozd fel."

Mi történik pontosan: Claude beolvassa az összes fájlt a `raw/` mappában, azonosítja a feldolgozatlan anyagokat, és mindegyikből egy szintetizált, strukturált wiki oldalt hoz létre a `wiki/` mappában. Ha az anyag már részben feldolgozva van, frissíti a meglévő oldalt. Végül frissíti az `index.md`-t az új bejegyzésekkel.

Mikor használd: amikor új nyers anyag kerül a `raw/` mappába és azt szeretnéd, hogy beépüljön a vault tudásbázisába.

### `/query [kérdés]`

Ezt akkor használod, ha valamit meg akarsz tudni a vault tartalmából, és azt szeretnéd, hogy Claude kizárólag a vault jelenlegi tudásából válaszoljon — ne találjon ki semmit, ne tegyül hozzá általános ismereteket.

Példa: `/query Mi volt az utolsó checkpoint a weboldal projektnél?` vagy `/query Mik a brand hangnem szabályok a LineiQ-nál?`

A `/query` azért hasznos, mert rákényszeríti Claude-ot, hogy hivatkozza a forrást — megmondja, melyik fájlból vette az információt. Így látod, hogy az adat megbízható-e, és frissíteni kell-e.

### `/status [projekt]`

Projekt státusz riportot generál. Claude beolvassa az adott projekt kontextus fájlját és a projekt sessions bejegyzéseit, és egy rövid összefoglalót ír: hol tart a projekt, mi a következő lépés, van-e blocker.

Példa: `/status lineiq_weboldal` vagy `/status klient_saas`

Ez azért hasznos, mert nem kell fejben tartani minden projekt állapotát — a vault-ban van, Claude előhozza.

### `/log [gondolat]`

Gyors bejegyzés a naplóba. Nem kell kinyitni a `log.md`-t, nem kell dátumot írni — Claude automatikusan hozzáfűzi a mai dátummal.

Példa: `/log Áronnal megbeszéltük, hogy az első cold outreach leveleket május végéig elküldjük.`

Ez azért hasznos, mert a napi döntések, megfigyelések, megbeszélések ne vesszenek el — legyen egy időrendi nyomuk.

### `/lint`

Átfésüli a vault-ot és megkeres mindent, ami törött vagy elavult: hiányzó hivatkozások (ha egy fájlra hivatkozunk, de a fájl nem létezik), projekt fájlok ahol a státusz "tervezési fázis" de már régen aktív, sessions bejegyzések amikben "következő lépés" szerepel de az már megtörtént.

Ezt havonta egyszer érdemes futtatni, hogy a vault ne tömjön el elavult információkkal.

---

## NotebookLM integráció

A NotebookLM (`python -m notebooklm`) egy külön eszköz, ami a vault mellett él. Arra való, hogy nehéz, nagy mennyiségű adatot dolgozz fel — sok PDF-et, YouTube videót, weboldalakat.

Hogyan illeszkedik a workflow-ba: amikor egy témáról kutatást akarsz végezni, Claude létrehoz egy NotebookLM notebookot, hozzáadja a forrásokat, kérdéseket tesz fel a tartalomnak, majd a szintetizált eredményt Markdown riportként letölti és berakja a vault `wiki/` mappájába. Ezt csináltuk ma is — a Claude x Obsidian elemzésnél 10 YouTube videót adtunk hozzá, NotebookLM feldolgozta, a riport bekerült a vault-ba.

A NotebookLM nem helyettesíti a vault-ot, hanem kiegészíti. A vault az operatív memória, a NotebookLM a nehéz kutatási munka eszköze.

---

## Hogyan néz ki egy tipikus munkamenet

Megnyitod Claude Code-ot a vault könyvtárban. Claude automatikusan beolvassa a `home.md`-t (ez minden Claude Code projekt esetén megtörténik, mert a `home.md` CLAUDE.md-ként van konfigurálva). Ha van sessions/ bejegyzés, azt is beolvassa, és tudni fogja, hol tartotok.

Elkezdesz dolgozni. Például azt mondod: "Dolgozzunk a weboldal projekten, a hero szekción." Claude megnézi a `projects/lineiq_weboldal/weboldal.md`-t és a `wiki/design_language.md`-t, és ezek alapján tud segíteni — ismeri a tech stack-et, a design tokeneket, az animációs szabályokat.

Munka közben, ha valami döntés születik, azt megkérheted Claude-tól, hogy rögzítse: "Jegyezd fel, hogy a hero szekciónál a Kranky font kerül a főcím alá." Claude beírja a megfelelő helyre.

Session végén azt mondod: "Foglald össze a mai munkát." Claude megírja a session összefoglalót a `sessions/` mappába, frissíti a `hot.md`-t az aktuális fókusszal, és ha szükséges, frissíti a projekt kontextus fájlját is.

Legközelebb onnan folytatjátok, ahol abbahagytátok.

---

## Az ügyfélmappa működése

Amikor az első egészségügyi ügyfél aláír, az alábbi lépéseket kell megtenni:

Másold le a `projects/ugyfelek/_template/` mappát, nevezd át az ügyfél nevére (például `projects/ugyfelek/dr_kovacs_esztetika/`). Nyisd meg az `ugyfelsablon.md`-t és töltsd ki az alapadatokat: iparág, kapcsolattartó, szerződési dátumok.

Ezután Claude már tud az ügyfélről kérdezni. Ha azt kérdezed: "Mi a státusza a Dr. Kovácsék projektnek?", Claude megnézi a sablon fájlt és megmondja.

Ahogy az együttműködés előrehalad, a sablon gazdagodik. Az onboarding interjú tartalma bekerül a `01_inputs/` mappába, a brand hangnem meghatározódik és bekerül a `brand_voice.md`-be, a checkpoint jóváhagyások bekerülnek a státusz táblázatba. Ha valami nem úgy ment, ahogy terveztük — például az ügyfél nem szerette az első logóváltozatot — az bekerül a "tanult hibák" táblázatba. Ez megakadályozza, hogy ugyanazt a hibát kétszer kövessük el.

---

## Amit nem kell csinálni

Nem kell mindent kézzel dokumentálni. Claude-ra bízod, hogy jegyezze fel a döntéseket, frissítse a projekt fájlokat, írja a session összefoglalókat. A te dolgod az, hogy megkérd rá — vagy beállítod, hogy automatikusan tegye (a home.md-ben ott van az utasítás, hogy session végén mindig írjon összefoglalót).

Nem kell aggódni a vault méretén. A markdown fájlok kicsik, Obsidian gyorsan indexeli őket, Claude pedig szelektíven olvassa be csak azt, amire szüksége van.

Nem kell minden fájlt tökéletesen rendben tartani. A `raw/` mappa szándékosan kaotikus lehet — az a lényege. A `/ingest` parancs rendcsinál belőle.

---

## Gyors referencia

| Mit akarsz | Mit kell mondani |
|---|---|
| Nyers anyagot feldolgoztatni | `/ingest` |
| Valamit megkeresni a vault-ban | `/query [kérdés]` |
| Projekt státuszt lekérni | `/status [projekt neve]` |
| Gyors bejegyzést naplózni | `/log [gondolat]` |
| Törött linkeket megkeresni | `/lint` |
| Session összefoglalót írni | "Foglald össze a mai munkát" |
| NotebookLM kutatást indítani | "/notebooklm" és leírod, mit keresel |
| Vault-ot frissíteni egy döntéssel | "Jegyezd fel, hogy..." |
| Folytatni ahol abbahagytátok | Csak nyisd meg — Claude olvassa a sessions/-t |

---

*Vault verzió: 1.1 | Utolsó frissítés: 2026-05-17*
