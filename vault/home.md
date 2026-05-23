# LineiQ Vault

Ez a vault a LineiQ teljes tudásbázisa. Markdown fájlokból álló adatbázis, amiből Claude és Claude Code egyaránt táplálkozik — kódoláskor, stratégiai munkánál és ügyfélmunkánál egyaránt.

---

## Kik vagyunk

Kondora Kristóf és Sütő Áron társalapítók. Rozmann Botond fejlesztőként dolgozik, nem alapítóként.

Kristóf felelős a fejlesztésért, vizuális identitásért és fizetett hirdetésekért. Áron felelős a stratégiáért, salesért, ügyfélkapcsolatokért és organikus közösségi médiáért.

---

## Mi a LineiQ

Prémium brandépítő ügynökség és szoftverház. Egyetlen egységes csomag: setup díj egyszerre, utána havi retainer. Az első ügyfélkör egészségügyi vállalkozások — de LineiQ nem egészségügyi ügynökségként pozicionál. Awwwards-szintű nyugat-európai minőség a magyar piacra. Indulás: 2026. július.

A háromszög modell: LineiQ a csúcson, Miért? és Kova az alap két sarkán. Minden út a LineiQ-hoz vezet vissza.

---

## A vault tartalma

**wiki/** — feldolgozott, strukturált tudás. Ide kerül minden, ami érett és hivatkozható.

- [[wiki/lineiq_fundamentum]] — stratégia, pozicionálás, háromszög modell, mérföldkövek
- [[wiki/design_language]] — teljes design rendszer, CSS tokenek, animáció, komponensek
- [[wiki/service_delivery]] — setup fázis, retainer, deliverable-ök, árazás, ügyfélkezelés
- [[wiki/vallalati_kultura]] — elvek, döntéshozatal, hibakultúra, csapatépítés
- [[wiki/notebooklm_rendszer]] — NotebookLM CLI + skill architektúra, telepítés, LineiQ use case-ek
- [[wiki/claude_obsidian_elemzes]] — 10 videó elemzése NotebookLM-mel: Karpathy-módszer, vault architektúra, agency workflow

**raw/** — nyers beérkező anyagok. Ötletek, web clipek, feldolgozatlan gondolatok.

**goals/** — LineiQ célok negyedéves és hosszú távú bontásban.

- [[goals/2026]] — 2026-os célok (Q3 cégalapítás, Q4 SaaS launch, 2027 Miért? indulás)

**projects/** — minden aktív projekt saját mappában, projekt-specifikus fájllal.

- [[projects/lineiq_weboldal/weboldal]] — LineiQ weboldal (Next.js, indulás előtt)
- [[projects/lineiqgroup.com/weboldal_architektura]] — Weboldal architektúra dokumentum (oldalstruktúra, portálok, Academy)
- [[projects/klient_saas/klient]] — Klient SaaS (ügynökségkezelő szoftver)
- [[projects/pabau_adaptacio/pabau]] — Pabau adaptáció (egészségügyi foglalórendszer)
- [[projects/codect/codect]] — CODECT SaaS (kollaborációs réteg AI-alapú csapatoknak)
- [[projects/ugyfelek/_template/ugyfelsablon]] — Új ügyfél sablon

**team/** — csapattagok profilfájljai, szerepkörök és projekt-hozzárendelések.

- [[team/kondora_kristof]] — Kondora Kristóf, társalapító
- [[team/suto_aron]] — Sütő Áron, társalapító
- [[team/rozmann_botond]] — Rozmann Botond, fejlesztő

---

## Kommunikáció és stílus

Legyél nyers és lényegretörő. Magabiztos hangnem, nem magyarázkodós. Kerüld a klisé ügynökségi nyelvezetet. Írásban ne használj felsorolásjeleket és kötőjeleket — vesszővel és kötőszavakkal dolgozz.

Ha valamit nem tudsz, kérdezz — ne találj ki, ne feltételezz.

---

## Mappa-tulajdonlás

A `wiki/` mappa Claude tulajdona — ide kerül minden szintetizált, strukturált tudás, Claude olvassa és írja. A `raw/` mappát kizárólag olvassa, soha nem szerkeszti — ezek az ember által készített megváltoztathatatlan forrásanyagok. A `projects/` mappában ügyfél-specifikus dokumentumokat olvas és frissít. A `sessions/` mappába minden munkamenet végén összefoglalót ír.

---

## Session memória

Minden munkamenet végén írj rövid összefoglalót a `sessions/` mappába. Formátum: `sessions/YYYY-MM-DD_tema.md`. Az összefoglaló tartalmazza: mit csináltunk, mi a következő lépés, és van-e valami amit fontos megjegyezni a következő munkamenethez. Ha a session elején nincs más utasítás, olvasd el a legutóbbi sessions/ bejegyzést — ez adja a folytonosságot.

---

## Slash parancsok

`/ingest` — Beolvassa a `raw/` mappát, szintetizált összefoglalókat ír a `wiki/`-be, frissíti az `index.md`-t.

`/query [kérdés]` — Megválaszolja a kérdést kizárólag a vault jelenlegi tartalma alapján, forrásokkal hivatkozva.

`/status [projekt]` — Projekt státusz riportot generál az adott projekt sessions.md-je és kontextus fájlja alapján.

`/log [gondolat]` — Hozzáfűz egy bejegyzést a `log.md`-hez az aktuális dátummal.

`/lint` — Megkeresi a törött linkeket, hiányzó szekciókat, elavult hivatkozásokat a vault-ban.

---

## Elérési utak

`~/lineiq/vault/` — saját Git repo, Obsidian nyitja meg.
`~/lineiq/web/` — saját Git repo, VSCode és Claude Code dolgozik benne.

Részletes használati útmutató: [[vault_hasznalat]]
