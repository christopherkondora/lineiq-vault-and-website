# CODECT — Projekt Kontextus

*Kapcsolódik: [[home]], [[wiki/lineiq_fundamentum]]*

---

## Mi ez

Kollaborációs réteg kis fejlesztői csapatoknak, akik AI agentekkel építenek. Nem szerkesztő — kísérőalkalmazásként fut a Cursor/VSCode mellett. Terminálból indul, böngészőben nyílik meg. Nincs telepítővarázsló, nincs új eszköz tanulása.

Célcsoport: indie SaaS fejlesztők és vibecoders, akik 1-3 emberrel közösen építenek. Alapszinten értik a Gitet, AI agentekre támaszkodnak a nehéz munkához.

Részletes termékleírás: [[projects/codect/CODECT_OSSZEFOGLALU_HU]]

---

## Kapcsolat a LineiQ-val

A CODECT a LineiQ **cég** alá tartozik, de nem a LineiQ **brand** része. Önálló termékbrand, saját névvel és identitással. Nem jelenik meg LineiQ-s termékként a piacon.

---

## A probléma

Az AI-alapú kódolóeszközök egyéni fejlesztőkre optimalizáltak. Két ember, aki egyszerre futtat agent sessionöket ugyanazon a kódbázison, koordináció nélkül merge conflict káoszt, duplikált logikát és szétcsúszó kódstílust produkál. Nincs olyan eszköz, ami ezt a koordinációt megoldaná.

---

## Fő funkciók

**Awareness Layer** — valós idejű nézet arról, ki melyik fájlokon dolgozik agenttel. Jelzi az ütközést mielőtt merge conflict lesz belőle. Ez a CODECT legfőbb megkülönböztető jegye.

**Session Manager** — munkamenet indításakor automatikusan felszínre hozza a releváns kontextust: AGENTS.md, ARCHITECTURE.md, interface-szerződések, kapcsolódó issue-k. Jobb kontextus, konzisztensebb kimenet.

**Beépített Skilletek** — előre definiált AI munkafolyamatok, amelyek a projekt teljes kontextusával futnak. Pl.: ötletből PRD, PRD-ből GitHub issue-k, konzisztencia-ellenőrzés, átadási jegyzetek.

**PR Queue** — csapat nyitott pull requestjei egy nézetben, opcionális agent-alapú konzisztencia-ellenőrzéssel merge előtt.

---

## Technikai alap

GitHub CLI és GitHub API alapon — a fejlesztőknek nem kell új verziókezelőt tanulni. Meglévő repo, branch, issue és PR struktúra marad. Session regisztrációs rendszer az aktív agent hatókörök csapaton belüli követésére.

---

## Jövőkép

Elsődleges növekedési irány: 5-10 fős csapatok kiszolgálása, ahol a koordinációs probléma még élesebb. Másodlagos irány: oktatás — TypeScript, JavaScript, Electron, AI agent alapok. Eszközből közösséggé és márkává.

---

## Státusz

Tervezési fázis.

---

## Részletek

*(feltöltés a fejlesztési folyamat során)*
