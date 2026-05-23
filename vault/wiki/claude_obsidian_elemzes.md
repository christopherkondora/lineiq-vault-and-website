# Claude x Obsidian elemzés

Forrás: 10 YouTube videó a Claude x Obsidian témakörből, NotebookLM-ben feldolgozva és LineiQ-ra szabva. A Karpathy-módszer 2026 elején vált virálissá — az X-en 16 millió megjelenés 48 óra alatt (2026. április 3.).

---

## Elemzett videók

| # | Cím | URL |
|---|-----|-----|
| 1 | Claude Code + NotebookLM + Obsidian = GOD MODE \| Full Workflow | [link](https://www.youtube.com/watch?v=pTcQkd7k5ls) |
| 2 | How To Build The ULTIMATE AI Second Brain (Obsidian + Claude Code) | [link](https://www.youtube.com/watch?v=4l8MXYUqGaA) |
| 3 | How to Build an AI Second Brain \| Obsidian + Claude Code | [link](https://www.youtube.com/watch?v=HHTRAQXQRxM) |
| 4 | Claude Code + Obsidian = Best AI-Driven Knowledge Base | [link](https://www.youtube.com/watch?v=gNAz5VMHOZE) |
| 5 | Claude + Obsidian = The Second Brain that Make Claude More Powerful | [link](https://www.youtube.com/watch?v=YwisPa5vEfM) |
| 6 | How I Use Obsidian + Claude Code to Run My Life | [link](https://www.youtube.com/watch?v=6MBq1paspVU) |
| 7 | Obsidian + Claude Code: The Second Brain Setup That Actually Works | [link](https://www.youtube.com/watch?v=Y2rpFa43jTo) |
| 8 | Claude Code + NotebookLM + Obsidian = GOD MODE | [link](https://www.youtube.com/watch?v=kU3qYQ7ACMA) |
| 9 | Claude + Karpathy's Second Brain is INSANE | [link](https://www.youtube.com/watch?v=5FiHjotg2zU) |
| 10 | Claude Code x Obsidian Second Brain (Andrej Karpathy) | [link](https://www.youtube.com/watch?v=d5-eFi4YWmQ) |

NotebookLM notebook ID: `e6ceb91b-5179-44ed-893f-db553496cfa8`

---

## Executive Summary

A Second Brain rendszer az állapot nélküli AI interakcióktól — ahol az AI "amnéziás" sessionök között — egy tartós, önfejlesztő tudásgráf felé mozdul. Egy prémium ügynökség számára ez a rendszer digitális hadseregként működik. Egy "agy" (az ügynökség mag-stratégiája) irányítja az al-márkákat (projektek/ügyfelek) azzal, hogy abszolút kontextust tart fenn célok, brand hangnem és projekt-előzmények felett.

A **Raw adat** (ember által kezelt, megváltoztathatatlan rekordok) és a **Wiki** (AI által kezelt, szintetizált értelmezések) szétválasztásával a rendszer tényszerű pontosságot biztosít, miközben lehetővé teszi a gyors szintézist és deliverable-generálást.

---

## A Karpathy-módszer főbb mintái

| Elem | Leírás |
|------|--------|
| Eszköz-szimbiózis | Obsidian adja a vizuális interfészt és a lokális markdown tárolást; Claude Code adja az agentikus erőt fájlok olvasásához, írásához és szervezéséhez |
| Hűség-szeparáció | A "Raw" mappa tartalmazza az eredeti forrásokat (emailek, átirat). A "Wiki" mappa tartalmazza Claude szintetizált összefoglalóit és összekötött fogalmait |
| Állapottalanság megkerülése | Claude Code természetéből adódóan állapot nélküli. A Second Brain azzal adja meg Claude-nak a "hosszú távú memória szupererejét", hogy kényszeríti a vault elolvasásában minden session előtt |
| Ellenőrzési hurok | Egy "Lint" folyamat health check-eket végez törött linkek, árva oldalak vagy ellentmondások megtalálásához a tudásbázisban |

---

## Ügynökség-specifikus implementációs útmutató

### 1. A háromszög modell — LineiQ mint agy

Az ügynökség (LineiQ) a vault architektúra csúcsán ül.

**Az Agy (Meta-réteg):** Tartalmazza az ügynökség alapértékeit, magas szintű stratégiáját és a `CLAUDE.md` szabályokat, amelyek az összes al-márkát irányítják.

**Al-márkák (Projekt-réteg):** Az egyes ügyfél-mappák (pl. `Miért/`, `Kova/`) "Katonaként" működnek. Claude kontextust vált egy adott ügyfél vault-jára, hogy az adott brand hangnemének és követelményeinek megfelelő feladatokat hajtson végre.

### 2. Ügyfél projektmenedzsment és nyomon követés

Claude a vault-ot használja projekt-fázisok nyomon követéséhez (Felfedezés, Design, Megvalósítás, Átadás).

Kontextuális státusz: Claude meg tudja válaszolni a "Mi a 2. fázis státusza az egészségügyi ügyfélnél?" kérdést a `projects.md` vagy `sessions.md` fájl olvasásával.

Automatizált onboarding: Egyedi "Projekt Onboard" skill feldolgozza az ügyfél Gmail label-jeit és lokális PDF-jeit, és azonnal generál egy projekt-áttekintést és ütemtervet.

### 3. Brand hangnem konzisztencia

A `CLAUDE.md` fájl "Személyre szabott felhasználói kézikönyvként" működik. Kódolja a stílusútmutatót, kritikus korlátokat és domain kontextust.

---

## Vault architektúra terv

### Javasolt mappastruktúra

```
vault/
├── CLAUDE.md                  ← az agy szabálykészlete
├── home.md                    ← belépési pont Claude-nak
├── index.md                   ← navigáció
├── log.md                     ← napi audit trail
├── hot.md                     ← aktuális fókusz
│
├── wiki/                      ← Claude tulajdona, szintetizált tudás
├── raw/                       ← ember tulajdona, megváltoztathatatlan forrás
│   └── ideas/
├── goals/                     ← stratégiai célok
├── projects/                  ← aktív projektek
│   ├── lineiq_weboldal/
│   ├── klient_saas/
│   ├── pabau_adaptacio/
│   └── ugyfelek/
│       └── _template/
└── sessions/                  ← Claude session összefoglalók (javasolt bővítés)
```

### A CLAUDE.md felépítése

A vault gyökerében lévő `CLAUDE.md` (jelenleg `home.md`) három fő blokkot kell tartalmazzon:

**Projekt struktúra:** Definiálja mappa-tulajdonlást — Claude a `wiki/` mappát "olvassa és írja", a `raw/` mappát csak olvassa, soha nem szerkeszti.

**Stílusútmutató:** Az ügynökség "Brand Hangnemét" és kommunikációs szabályait definiálja (jelenleg szerepel a `home.md`-ben).

**Domain kontextus:** Kulcsszemélyeket, visszatérő témákat, ügyfél célokat és projektállapotokat listáz.

### Alapvető slash parancsok

| Parancs | Funkció |
|---------|---------|
| `/ingest` | Beolvassa a `raw/` mappát, összefoglalókat ír a `wiki/`-be, frissíti az `index.md`-t |
| `/query` | Szintetizált választ ad egy kérdésre kizárólag a vault jelenlegi tudása alapján |
| `/lint` | Átvizsgálja törött linkekért, hiányzó front matter-ért, elavult összefoglalókért |
| `/log` | Hozzáfűz egy gyors gondolatot vagy audit trail bejegyzést a `log.md`-hez |
| `/status` | Projekt státusz riportot generál a `sessions.md` és projekt fájlok alapján |

---

## Prioritási akciók LineiQ-ra

**Azonnal elvégezhető** — a jelenlegi vault struktúrán belül:

1. A `home.md`-t egészítsd ki egy "Mappa-tulajdonlás" szekcióval (Claude mit írhat és mit nem)
2. Hozz létre `sessions/` mappát és add a `home.md`-hez — minden session után Claude ide menti az összefoglalót
3. A `projects/ugyfelek/_template/` sablont bővítsd: `sessions.md`, `brand_voice.md`, `past_mistakes.md`

**Következő lépés** — az ügyfél-onboarding automatizálása:

4. Adj hozzá Gmail integráció lehetőséget (Gmail MCP már bekötve) — ügyfél emailek automatikus ingestálásához
5. Hozz létre `/ingest` skill-t, ami a `raw/` mappát feldolgozza és `wiki/` bejegyzéseket generál

**Hosszabb távon** — a háromszög modell vault szintű megvalósítása:

6. Az al-projektek (Miért?, Kova) saját CLAUDE.md kontextust kapjanak
7. NotebookLM-et használd nehéz kutatási feladatokhoz (sok PDF/videó), a szintetizált eredményt töltsd vissza a vault-ba

---

## Glosszárium

**Front Matter (YAML):** Metaadatok egy Markdown fájl tetején (Forrás, Dátum, Téma), amelyek segítik Claude-ot az információk kategorizálásában.

**Ingest ciklus:** A folyamat, amelynek során egy "fordító" (Claude) nyers forrásokat kereshető wiki-vé alakít.

**MOC (Map of Content):** Obsidianban egy index oldal, amely összekapcsolja az egy témához kapcsolódó összes feljegyzést.

**NotebookLM:** Google eszköz nehéz token-feldolgozás kiszervezéséhez; nagy PDF/YouTube adathalmazokat elemez és deliverable-öket ad vissza Claude Code-nak.

**Stateless (állapot nélküli):** Az AI alapértelmezett természete, ahol mindent elfelejt, amint egy session lezárul.

**Vault:** Az Obsidianban lévő szülőmappa, amely az összes feljegyzést, mellékletet és konfigurációt tartalmazza.

---

*Generálva: 2026-05-17 | NotebookLM notebook: e6ceb91b | Elemzett videók: 10*
