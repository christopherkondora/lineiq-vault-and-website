# Session összefoglaló — 2026-05-22

**Téma:** Jogi keretek mélykutatás, NotebookLM workflow korrekció, research skill létrehozása

---

## Mit csináltunk

Mélykutatást végeztünk a LineiQ vállalkozásalapítási és fenntartási jogi kereteiről: AAM, Kft alapítás, adózás (KIVA/TAO), könyvelő, ügyvéd, munkavállalók felvétele, bérek, próbaidő. A kutatás két menetben zajlott.

**Első menet (hibás workflow):** WebSearch + WebFetch alapú adatgyűjtés, majd az összefoglalt saját markdown fájlokat adtuk hozzá a NotebookLM notebookhoz forrásként. A felhasználó visszajelzése alapján ez nem az elvárás szerinti workflow volt — a NotebookLM-nek az eredeti forrásokat kell látnia, nem egy közvetített összefoglalót.

**Második menet (helyes workflow):** 27 eredeti URL (ügyvédi blogok, könyvelői szakoldalak, Bookkeepie, Acounto, Mfor, NAV, bérkalkulátor oldalak) hozzáadva közvetlenül a notebookhoz. Magyar nyelvű study guide és briefing doc generálva, letöltve.

**Felhasználói szerkesztések:** A `01_vallalkozasi_formak.md`, `02_kft_alapitas.md` és `03_adozas.md` fájlokat Kristóf átírta LineiQ-specifikus, Szombathely-specifikus tartalommal — ezek a végleges, döntéshordozó verziók.

**Research skill létrehozva:** `~/.claude/skills/research/SKILL.md` — NotebookLM deep research (`source add-research --mode deep`) elsődleges adatgyűjtésre, Claude WebSearch kiegészítésként, magyar output, szintetizált vault fájlok.

**Létrehozott fájlok:**
- `wiki/jogi_keretek/` — index + 6 témafájl + 2 NotebookLM report (v1 notebook, saját fájlokból)
- `wiki/jogi_keretek_v2/` — 2 NotebookLM report (v2 notebook, 27 eredeti URL-ből)
- `~/.claude/skills/research/SKILL.md` — új research skill

**NotebookLM notebookok:**
- v1 (saját fájlok): `700f274f-4fb8-4a3f-b0a2-0b1c75f2b653`
- v2 (eredeti URL-ek, 27 forrás): `07b6627c-1316-4f11-a0b2-ba558ea393d3`

## Következő lépés

Könyvelő és ügyvéd keresése Szombathelyen — `/research könyvelő ügyvéd szombathely vállalkozás` az új skill tesztelésére is jó alkalom.

## Megjegyezni

A jogi_keretek/01-03 fájlok Kristóf keze nyomát viselik — ezek döntéshordozó dokumentumok (pl. KIVA választás indoklása, Szombathely-specifikus ügyvédi díjak). Nem felülírni, csak bővíteni szabad. A research skill `language set hu` → generálás → `language set en` sorrendben fut, a globális NotebookLM beállítás visszaállítása kötelező.
