# NotebookLM rendszer

## Mi ez és mi nem ez

A `notebooklm-py` nem MCP szerver. Az MCP szerverek (mint a Supabase vagy a Google Drive integráció) új tool-okat adnak Claude-nak, amik megjelennek az eszköztárában. A `notebooklm-py` ezzel szemben:

**CLI tool + Claude Code skill.** A `SKILL.md` fájl megtanítja Claude Code-nak, hogyan futtasson `python -m notebooklm` CLI parancsokat. Claude nem kap új API endpoint-ot, hanem shell parancsokat hajt végre, mint egy ügyes szkript.

Aktiválás Claude Code-ban: `/notebooklm` vagy természetes nyelven, például "hozz létre egy podcastot erről".

---

## Architektúra

```
Claude Code (SKILL.md útmutatás alapján)
    ↓ shell parancsok
notebooklm CLI (python -m notebooklm)
    ↓ Python async client
Google NotebookLM (nem dokumentált batchexecute RPC API)
```

Rétegek belülről kifelé:

**RPC réteg** (`rpc/types.py`, `encoder.py`, `decoder.py`) — Google belső protokolljával kommunikál. Obfuszkált method ID-k, amik bármikor változhatnak.

**Core réteg** (`_core.py`) — HTTP kliens, CSRF token kezelés, request counter.

**Client réteg** (`client.py`, `_notebooks.py`, `_sources.py`, `_artifacts.py`, `_chat.py`, `_research.py`) — névteres async API, például `client.notebooks.create()`, `client.artifacts.generate_audio()`.

**CLI réteg** (`cli/`) — Click alapú parancsok, JSON kimenet, fájl letöltés.

---

## Telepítés állapota (2026-05-17)

- Python 3.13.13
- notebooklm-py 0.4.1 telepítve (`pip install "notebooklm-py[browser]"`)
- `[cookies]` extra kihagyva: Python 3.13+ nem támogatja (rookiepy build hiba)
- Playwright 1.58.0 már meglévő, Chromium telepítve
- Skill telepítve: `~/.claude/skills/notebooklm/SKILL.md`
- **AUTH: még nincs bejelentkezés** — `python -m notebooklm login` szükséges

### PATH probléma Windows-on

A `notebooklm.exe` települ ide:
`C:\Users\chris\AppData\Local\Packages\PythonSoftwareFoundation.Python.3.13_qbz5n2kfra8p0\LocalCache\local-packages\Python313\Scripts`

Ez nincs a PATH-on. Claude Code minden parancsot `python -m notebooklm` formában futtat, nem `notebooklm` direktben.

---

## Bejelentkezés (egyszeri)

Az autentikáció Playwright böngészőt nyit, a cookies `~/.notebooklm/profiles/default/storage_state.json`-ban tárolódnak. Utána minden session újra használja.

```bash
python -m notebooklm login
python -m notebooklm auth check --test --json
```

Ha "status": "ok" és "checks.token_fetch": true, kész. A `python -m notebooklm status` NEM auth ellenőrzés, csak a kiválasztott notebook-ot mutatja.

---

## Kulcsképességek

### Notebook és forrás kezelés

```bash
python -m notebooklm create "LineiQ Research Q3"
python -m notebooklm source add "https://..."
python -m notebooklm source add "./brief.pdf"
python -m notebooklm ask "Foglald össze a főbb pontokat"
```

### Tartalomgenerálás

| Típus | Formátum | Megjegyzés |
|---|---|---|
| Audio Overview | MP3/MP4 | 4 stílus (deep-dive, brief, critique, debate), 50+ nyelv |
| Video Overview | MP4 | 3 formátum, 9 vizuális stílus |
| Slide Deck | PDF, PPTX | egyedi dia módosítás is |
| Quiz | JSON, MD, HTML | nehézségi szint állítható |
| Flashcard | JSON, MD, HTML | — |
| Mind Map | JSON | web UI-ban nem elérhető export |
| Infographic | PNG | 3 orientáció |
| Riport | MD | study guide, blog post, briefing |
| Data Table | CSV | természetes nyelvű struktúra |

### Research agent

```bash
python -m notebooklm source add-research "Claude x Obsidian rendszerek 2025"
```

Automatikusan keres a weben és importálja a forrásokat a notebook-ba.

---

## LineiQ use case-ek

### Ügyféldossziék

Minden ügyfélhez egy notebook: brief, meeting notes, deliverable-ök. Chattel kérdezhető bármi a kontextusból.

```bash
python -m notebooklm create "Ügyfél: [Név] 2026"
python -m notebooklm source add "./projects/ugyfelek/nev/brief.pdf"
python -m notebooklm ask "Mik az ügyfél legfontosabb fájdalompontjai?"
```

### Piackutatás

Research agent-tel azonnal forrásokat gyűjt egy témakörből, majd audio overview-t generál belőle — útközben meghallgatható összefoglaló.

### Slide deck ügyfeleknek

Setup fázis végén automatizált slide generálás a notebook-ból, aztán letöltés PPTX-be és szerkesztés.

### Versenytárs elemzés

URL lista hozzáadása forrásként, aztán mind map export vizuális összehasonlításhoz.

---

## Korlátok

Információn alapuló kockázatok:

**Nem dokumentált API.** Google bármikor megváltoztathatja a belső endpoint-okat. Ha a CLI egyszer eltörik, az RPC method ID-k (`rpc/types.py`) frissítést igényelnek.

**Rate limit.** Tömeges műveleteknél késleltetések szükségesek.

**Cookies lejárat.** A `storage_state.json` időnként frissítést igényel. `python -m notebooklm auth refresh --quiet` cron-ba tehető.

**Python 3.13+.** A `[cookies]` extra (browser cookies importálás) nem elérhető. Csak interaktív login működik.
