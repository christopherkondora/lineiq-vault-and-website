# Session összefoglaló — 2026-05-17

**Téma:** Vault rendszer kiépítése, optimalizálása és kontextus-korrekciók

---

## Mit csináltunk

**NotebookLM CLI skill telepítve és autentikálva.** A tool nem MCP szerver, hanem CLI skill — a `SKILL.md` tanítja Claude-nak a parancsokat. Elérés: `python -m notebooklm`. Auth tárolva: `~/.notebooklm/profiles/default/storage_state.json`.

**Claude x Obsidian kutatás elvégezve.** 10 YouTube videó hozzáadva egy NotebookLM notebookhoz (`e6ceb91b`), study guide riport generálva és a vault-ba mentve (`wiki/claude_obsidian_elemzes.md`). Kulcsfelismerés: a Karpathy-módszer (2026. április 3., 16M X-nézettség) robbantotta be a témát. A vault jelenlegi struktúrája nagyrészt helyes volt, de hiányzott a session memória és az ügyfélsablon mélysége.

**Vault struktúra optimalizálva.** `home.md` kiegészítve mappa-tulajdonlás szabályokkal, session memória utasítással és slash parancs definíciókkal. `sessions/` mappa létrehozva README-vel, sablonnal és az első bejegyzéssel. Ügyfélsablon bővítve (brand hangnem, tanult hibák tábla, KPI-ok, részletes mappastruktúra). `index.md` frissítve. `vault_hasznalat.md` létrehozva a vault gyökerében — részletes emberi útmutató a teljes rendszerhez.

**SaaS struktúra korrigálva.** A vault korábban tévesen kezelte a Klientet és a Pabaut "LineiQ portfólió termékekként". A valóság: ezek önálló brandek a LineiQ cég alatt, nem a LineiQ brand részei. A Klient a LineiQ előtt készült egyéni vállalkozásban. A `lineiq_fundamentum.md`-be bekerült a "Cég vs. brand" megkülönböztetés, a Klient és Pabau projekt fájlok keretezése korrigálva.

**Architekturális döntések tisztázva** (szóban, nem fájlban): egy vault az egész cégnek, több codebase saját CLAUDE.md-del; SaaS projektek a vault `projects/` mappájában élnek, de saját repo-ból fejleszthetők; a write-back (kód → vault) szándékos és manuális, nem automatikus.

## Következő lépés

LineiQ weboldal sprint — a `projects/lineiq_weboldal/weboldal.md` alapján meghatározni a következő fejlesztési lépéseket, és megírni a `~/lineiq/web/CLAUDE.md`-t, ami összeköti a web codebase-t a vault releváns részeivel.

## Megjegyezni

A `web/CLAUDE.md` még nem létezik vagy nincs megfelelően konfigurálva — ez a weboldal fejlesztés előfeltétele. Meg kell írni, mielőtt komoly sprint indul.

Az ügyfélsablon (`projects/ugyfelek/_template/ugyfelsablon.md`) bővítve, de a `brand_voice.md` és `sessions.md` fájlokat majd az első konkrét ügyfélmappán belül kell létrehozni — nem a sablonban, mert ügyfél-specifikus tartalom kerül beléjük.
