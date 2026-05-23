# Log

Minden változás, döntés és frissítés naplója. Formátum: `ÉÉÉÉ-HH-NN — mit — érintett fájlok`

---

## 2026-05-23

**SEO tudásbázis felépítve.** Teljes modern SEO és AI keresőoptimalizálási wiki 289 NotebookLM forrás + 8 párhuzamos WebSearch lekérdezés alapján, LineiQ kontextusra szintetizálva. Lefedett területek: E-E-A-T és zero-click stratégia, GEO/AEO implementáció Princeton-keretrendszerrel, Core Web Vitals és bot-menedzsment, topical authority cluster modell, 10 top szakértő elvrendszere, budget eszközök összehasonlítója, magyar piac sajátosságai. Érintett: `wiki/seo/` (új, 8 szintézis fájl + 2 NotebookLM report: study guide és briefing doc).

**Design language dokumentum szinkronizálva.** A `wiki/design_language.md` összevetésre került a `globals.css` és a `/styleguide` oldal aktuális állapotával, négy területen volt eltérés: duration tokenek (új `--duration-slowest`, `--duration-glacial`, módosult `--duration-crawl: 2800ms`), vonalrendszer (Radial cluster és Cascade típusok hozzáadva), tipográfia (`text-statement`, `text-label` új osztályok, `clamp()` értékek), gombok (`radius-pill`, nagyobb padding, fill-from-left hover animáció). Dokumentum v1.1-re frissítve. Érintett: `wiki/design_language.md` (frissítve).

---

## 2026-05-22

**Jogi keretek wiki teljes szintézis.** 36 forrás alapú NotebookLM notebook (v2, `07b6627c`) bővítve befektetési, kripto és bejelentett részesedés témákkal, két magyar nyelvű report generálva. WebSearch + WebFetch kiegészítéssel 7 szintetizált wiki fájl készült: vállalkozási formák, Kft alapítás, KIVA vs TAO adózás, befektetés (részvény/kripto/TBSZ/bejelentett részesedés), könyvelő díjak és szombathelyi ajánlások, ügyvéd, munkavállalók (teljesítménybér, próbaidő). Érintett: `wiki/jogi_keretek/` (új, 10 fájl: index + 7 szintézis + 2 report).

**Research skill létrehozva.** `/research [téma]` parancs: NotebookLM `source add-research --mode deep` elsődleges adatgyűjtéssel, Claude WebSearch kiegészítéssel, magyar language output, szintetizált vault fájlokkal. Érintett: `~/.claude/skills/research/SKILL.md` (új).

**Gránit Bank NER-kapcsolat és kockázatelemzés.** 142 forrás alapú NotebookLM mélykutatás + WebSearch: Tiborcz István ~43,2% tulajdonos (BDPST Zrt.), NPL ráta 0,03%, 2025 nettó nyereség 19 Mrd Ft (rekordév), MNB bírság 49M Ft (2025 márc., szimbolikus), OBA betétgarancia rendben. Konklúzió: betétvédelmi szempontból biztonságos, a kockázat reputációs és fejlődési pályabizonytalanság — nem pénzvesztés. Érintett: `wiki/granit_bank_kockazat/` (új, 4 szintézis fájl + 2 NotebookLM report + index), `sessions/2026-05-22_granit-bank-kockazatelemzes.md` (új).

**Bankszámla lehetőségek Kft-nek kutatva.** 45+ forrás, 2 NotebookLM report, 5 szintetizált wiki fájl. Ajánlott kombináció: Gránit Bank Alapszámla 2 + EUR devizaszámla (fő), Revolut Business Basic (opcionális kiegészítő). Kulcskorlát: BinX első számlaként nem nyitható új vállalkozásnak. Érintett: `wiki/bankszamla/` (új, 7 fájl: index + 5 szintézis + 2 report), `hot.md`, `sessions/2026-05-22_bankszamla-research.md` (új).

**Gránit Bank vs. MagNet Bank részletes összehasonlítás.** WebSearch + WebFetch alapú kutatás a két bank vállalkozói számlacsomagjainak konkrét díjaival, táblázatokkal, valódi havi költségbecsléssel és döntési mátrixszal. Gránit Alapszámla 2: 0 Ft/hó, min. 250 Ft utalási díj. MagNet Mini: 700 Ft/hó, min. 600 Ft utalási díj. MagNet Midi: 5 000 Ft/hó (nullázható 3,5 M Ft forgalomnál), 0,15% min. 250 Ft. Konklúzió: Gránit nyeri kis forgalomnál, Midi versenyképes 3,5 M Ft/hó felett. Érintett: `wiki/bankszamla/06_granit_vs_magnet.md` (új), `wiki/bankszamla/index.md` (frissítve), `wiki/bankszamla/02_bankok_osszehasonlitas.md` (frissítve).

**Alapítási döntések szintetizálva.** A mai sessionök kutatásaiból (jogi keretek, bankszámla, Gránit kockázat, Gránit–MagNet összehasonlítás) egyetlen hivatkozható döntési dokumentum készült: Kft forma, KIVA + AAM adózás, Gránit Bank Alapszámla 2 + EUR devizaszámla. Táblázatos összehasonlítás, indoklás és a még ellenőrizendő pontok listájával. Érintett: `wiki/alapitasi_dontesek.md` (új).

---

## 2026-05-21

**Vault dátumhibák javítva.** Minden jövőre mutató mérföldkő frissítve 2025-ről 2026-ra (cégalapítás, Q3/Q4 célok, weboldal indulás), a 2027-es Miért? mérföldkő is korrigálva a fundamentumban. Érintett: `home.md`, `projects/lineiq_weboldal/weboldal.md`, `wiki/lineiq_fundamentum.md`, `wiki/vallalati_kultura.md`.

**Weboldal architektúra kidolgozva.** 17 kérdéses grill session eredményeként teljes oldalstruktúra rögzítve: navigáció (Főoldal · Munkáink · Mit nyújtunk? · Rólunk · Kapcsolat · Academy), minden oldal specifikációja, Client Portal, Application Center, egységes Admin Panel, Academy subdomain és Supabase Auth döntés. Érintett: `projects/lineiqgroup.com/weboldal_architektura.md` (új), `home.md` (frissítve), `sessions/2026-05-20_weboldal-architektura.md` (új).

**PRD publikálva.** LineiQ Group Website teljes PRD megírva és publikálva a web projekt local issue trackerébe: problem statement, 26 user story, modulok (MunkáinkPage, MitNyujtunkPage, RolunkPage, KapcsolatPage, AuthModule, ClientPortalModule, ApplicationCenterModule, AdminPanelModule), implementációs és tesztelési döntések. Érintett: `C:\lineiq\web\.scratch\lineiqgroup-website\PRD.md` (új).

**Styleguide oldal kész.** A lineiqgroup.com weboldalra élő vizuális referencia oldal készült `/styleguide` útvonalon (noindex, nincs nav-linkelve). 9 szekció minden design tokenre, plusz súlyosabb animációs rendszer: új duration tokenek (`--duration-slowest`, `--duration-crawl: 2800ms`, `--duration-glacial: 4500ms`), motion tile-ok csak lassú in-out és expo variánsokra, ambient vonal két fázissal hullámzik, új Radial és Cascade vonaltípusok. Érintett: `C:\lineiq\web\web\src\app\styleguide\page.tsx` (új), `C:\lineiq\web\web\src\app\styleguide\styleguide.module.css` (új), `C:\lineiq\web\web\src\app\globals.css` (frissítve).

**Multi-page routing és Navbar refaktor.** A weboldal átállt single-page anchor navigációról multi-page Next.js App Router alkalmazásra. Navbar magyar route-okra váltott (Munkáink, Mit nyújtunk?, Rólunk, Kapcsolat, Academy external), Next.js `Link` komponenssel és prefetch-csel. Stub aloldalak közös `Placeholder` komponenssel, Footer átkerült `layout.tsx`-be a globális megjelenéshez, `SplashLink` belső route-okra Next `Link`-et használ. Érintett: `C:\lineiq\web\web\src\app\components\Navbar.tsx`, `Footer.tsx`, `SplashLink.tsx`, `Placeholder.tsx` (új), `Placeholder.module.css` (új), `layout.tsx`, `munkaink/page.tsx` (új), `mit-nyujtunk/page.tsx` (új), `rolunk/page.tsx` (új), `kapcsolat/page.tsx` (új).

**Főoldal PRD struktúrára.** A főoldal átalakult a PRD-ben rögzített hat szekciós struktúrára, teljesen magyar copy-val: Hero (Felejtsd el az átlagost), új Intro (rövid bemutatkozás), Work három kiemelt projektre szűkítve `/munkaink` CTA-val, új Process (Setup + Retainer fázis teaser) `/mit-nyujtunk` CTA-val, Manifesto magyar body szöveggel (signature elemek angolul maradnak), új CtaBlock a régi Contact helyén `/kapcsolat`-ra mutatva. A régi `Services` és `Contact` komponensek a repóban maradtak, de a főoldalból kivezetve. Build és lint zöld. Érintett: `C:\lineiq\web\web\src\app\page.tsx`, `components\Hero.tsx`, `Manifesto.tsx`, `Work.tsx`, `Work.module.css`, `Intro.tsx` (új), `Intro.module.css` (új), `Process.tsx` (új), `Process.module.css` (új), `CtaBlock.tsx` (új), `CtaBlock.module.css` (új).

**Hero szekció finomítása.** Headline visszaállt angolra (`Forget being / ordinary.`), a magyar alsor törölve. Háttér ghost word `átlagos` (italic Fraunces, szürke), SVG `text` + görbe `path` strikethrough-val, ami görgetésre `stroke-dashoffset` animációval rajzolódik be balról jobbra. A korábbi szürke téglalap helyett organikus SVG blob került be (nyolc Bézier-szegmenses amőba forma `--color-surface` kitöltéssel), ami felül érintkezik a viewporttal és túlnyúlik balra. GSAP ScrollTrigger paraméterek hangolva: ghost word `y: vh * 0.7` ellentartással kifut a viewport tetején ~100vh scrollnál, strike animáció `30% top`-nál fejeződik be, jóval a szó exit-je előtt. Érintett: `C:\lineiq\web\web\src\app\components\Hero.tsx`, `Hero.module.css`.

---

## 2026-05-17

**NotebookLM CLI skill telepítve.** `notebooklm-py 0.4.1` pip-pel feltelepítve, Playwright + Chromium kész, Google autentikáció elvégezve. Skill beírva: `~/.claude/skills/notebooklm/SKILL.md`. Elérés: `python -m notebooklm`. Érintett: `wiki/notebooklm_rendszer.md` (új).

**Claude x Obsidian kutatás.** NotebookLM notebook létrehozva (`e6ceb91b`), 10 YouTube videó hozzáadva forrásként (Karpathy-módszer, agency workflow témák), study guide riport generálva és letöltve. Érintett: `wiki/claude_obsidian_elemzes.md` (új).

**Vault struktúra optimalizálás.** `home.md` kiegészítve: mappa-tulajdonlás szabályok, session memória utasítás, slash parancs definíciók (`/ingest`, `/query`, `/status`, `/log`, `/lint`). `sessions/` mappa létrehozva README-vel és sablonnal. Ügyfélsablon bővítve: brand hangnem szekció, tanult hibák tábla, KPI-ok, részletes mappastruktúra. `index.md` frissítve AI rendszer szekcióval. Érintett: `home.md`, `sessions/README.md`, `sessions/_template.md`, `projects/ugyfelek/_template/ugyfelsablon.md`, `index.md`.

**Használati útmutató létrehozva.** Részletes leírás a vault működéséről, mappastruktúráról, slash parancsokról, NotebookLM integrációról, tipikus munkamenetről. Érintett: `vault_hasznalat.md` (új).

**SaaS struktúra korrekció.** Javítva: a Klient és a Pabau adaptáció nem a LineiQ brand részei, hanem önálló brandek a LineiQ cég alatt. Klient a LineiQ megalapítása előtt indult egyéni vállalkozás keretében. `lineiq_fundamentum.md`-be bekerült a "Cég vs. brand" megkülönböztetés és a SaaS szekció teljesen újraírva. Érintett: `wiki/lineiq_fundamentum.md`, `projects/klient_saas/klient.md`, `projects/pabau_adaptacio/pabau.md`, `index.md`.

**CODECT projekt felvéve.** `projects/codect/` mappa létrehozva. `codect.md` strukturált projekt kontextus fájllá bővítve a felhasználó által elhelyezett összefoglaló alapján: problématér, 4 fő funkció (Awareness Layer, Session Manager, Beépített Skilletek, PR Queue), technikai alap, jövőkép. Az eredeti összefoglaló nyers forrásként marad. Érintett: `projects/codect/codect.md` (frissítve), `projects/codect/CODECT_OSSZEFOGLALU_HU.md` (forrás, érintetlen).

**Csapat mappa létrehozva.** Három profilfájl jött létre szerepkörrel, felelősségi körökkel és projekt-hivatkozásokkal. Érintett: `team/kondora_kristof.md` (új), `team/suto_aron.md` (új), `team/rozmann_botond.md` (új).

**Csapattagok nevei linkelve.** A nevek kattintható Obsidian-linkké váltak három helyen. Érintett: `index.md`, `wiki/lineiq_fundamentum.md`, `home.md`.

**CODECT bekötve a vault-ba.** Bekerült a SaaS termékek közé a fundamentumban, és az index leírása pontosítva. Érintett: `wiki/lineiq_fundamentum.md`, `index.md`, `home.md`.

---

## 2025-05-16

Vault inicializálva. Alap struktúra létrehozva. Importálva: lineiq_fundamentum, design_language, service_delivery, vallalati_kultura. claude.md, index.md, log.md, hot.md feltöltve.

Három nyers ötlet bekerült a raw/ideas/ mappába: felveteli_algoritmus.md, kliens_portal_vizio.md, tanfolyam_platform.md.

Claude nevű fájlok átnevezve és elkülönítve: vault/claude.md → CLAUDE.md (vault brain, Claude Code entry point), projects/*/claude.md → kontextus.md (Obsidian projekt-context fájlok). web/CLAUDE.md tartalma web-specifikusra cserélve, vault referenciákkal. index.md projekt linkjei frissítve.

Második körös átnevezés: vault/CLAUDE.md → home.md (Obsidian home note), projects/*/kontextus.md → projekt-specifikus nevek (weboldal.md, klient.md, pabau.md, ugyfelsablon.md). Projekt fájlok tartalma bővítve: klient.md kliens portal vízióval, mindhárom projekt visszalinkel a home.md-re. web/CLAUDE.md referenciák frissítve.
