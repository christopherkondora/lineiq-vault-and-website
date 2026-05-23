# CODECT
### Kódolj. Kapcsolódj. Építs együtt.

---

## A probléma

Az AI-alapú kódolóeszközök drámaian felgyorsították az egyéni fejlesztőket, de egyben megnehezítették az együttműködést is. Ha két ember egyszerre futtat agent sessionöket ugyanazon a kódbázison, koordináció nélkül, az eredmény merge conflict káosz, duplikált logika és lassan szétcsúszó kódstílus. A létező eszközök — Cursor, Claude Code, GitHub Copilot — mind egyetlen embernek szólnak, aki egyedül dolgozik. Nincs olyan réteg, ami segítene két, három vagy négy embernek úgy használni az AI-t együtt, hogy a végén egy összefüggő, konzisztens termék jöjjön létre.

A legtöbb indie csapat és vibecoder, aki közösen szeretne valamit építeni, vagy teljesen elszigetelten dolgozik, vagy folyton egymás munkájába gázol. Az ehhez szükséges fegyelem — közös architektúra dokumentumok, előre egyeztetett interface-szerződések, gondos branch kezelés — valódi és meglévő probléma, csak éppen egy helyen elérhető eszköz még nem létezik rá. Ez az a rés, amit a CODECT betölt.

---

## Mi a CODECT

A CODECT egy kollaborációs réteg kis fejlesztői csapatoknak, akik AI agentekkel építenek. Nem szerkesztő. Nem próbálja felváltani a VSCode-ot, a Cursort vagy bármely más eszközt, amit a fejlesztők már használnak és szeretnek. Ehelyett kísérőalkalmazásként fut mellettük — indítsd el a terminálból, és megnyílik egy böngészőablak, ami a csapat közös munkaterülete lesz.

Gondolj rá úgy, mint a hadiszobára, miközben a szerkesztőd a műhely. A tényleges kódot Cursorban vagy VSCode-ban írjátok. A CODECT az a hely, ahol a csapat koordinál, nyomon követi egymás munkáját, közös munkafolyamatokat futtat, és gondoskodik arról, hogy az agenteknek konzisztens iránya legyen.

---

## Kinek szól

A CODECT elsődleges felhasználója az indie SaaS fejlesztő vagy vibecoder, aki egy-három másik emberrel közösen szeretne projekten dolgozni. Lehet, hogy kézzel nem ír sok kódot — AI agentekre támaszkodik a nehéz munkához. Alapszinten érti a Gitet, de nem feltétlenül van formális informatikai háttere. Valami valódit épít, és gyorsan akar haladni anélkül, hogy folyton tönkretenné egymás munkáját.

A jövőben a CODECT valamivel nagyobb fejlesztői csapatokat és ügynökségeket is kiszolgálhat, de az első verzió döntései a kis indie csapat szempontjai alapján születnek.

---

## Hogyan működik

A CODECT a GitHub CLI-re épül, vagyis a Gitet és a GitHubot használja alapként. A fejlesztőknek nem kell új verziókezelő rendszert tanulniuk — a meglévő repositoryjaik, brancheik, issue-jaik és pull requestjeik mind megmaradnak. A CODECT jobb felületet ad a köréjük szervezett koordinációhoz.

Amikor egy fejlesztő elindít egy sessiont, regisztrálja, min dolgozik — melyik feature-ön, mely fájlokban, milyen hatókörrel. Ez egy egyszerű lépés, de ez táplálja a CODECT legfontosabb funkcióját: az awareness layert.

### Az Awareness Layer

Az awareness layer valós időben mutatja minden csapattag számára, hogy a többiek agentje éppen mit csinál. Mielőtt elindítanád a saját sessionödet, a CODECT jelzi, ha egy csapattársad agentje már dolgozik az auth modulon, a fizetési folyamaton, vagy bármely más területen, amit te is el akartál kezdeni. Vagy vársz, vagy más feladatot választasz, vagy egyeztetek. Az ütközés így megelőzhető, ahelyett hogy egy fájdalmas merge conflict után kellene megoldani.

Ez az a funkció, ami máshol nem létezik csiszolt, hozzáférhető formában, és ez a CODECT legfőbb megkülönböztető jegye.

### A Session Manager

A session manager az, ahol egy fejlesztő elindítja a munkáját. Automatikusan felszínre hozza a sessionhöz szükséges kontextust — a közös AGENTS.md szabályfájlt, az aktuális architektúra dokumentumot, a csapat által egyeztetett interface-szerződéseket, valamint a feladathoz kapcsolódó nyitott issue-kat és specifikációkat. Az agent a megfelelő kontextust kapja anélkül, hogy a fejlesztőnek kézzel kellene összegyűjteni és bemásolni. Jobb kontextus, jobb és konzisztensebb kimenet.

### Beépített Skilletek

A CODECT egy válogatott beépített skill készlettel érkezik — előre definiált AI munkafolyamatokkal, amelyek a projekt teljes kontextusával futnak. Matt Pocock kódolási skilljei által ihletve, ezek kifejezetten többfejlesztős csapatoknak készülnek, és érezhetően jobb eredményt adnak, mint ugyanazokat a promptokat kézzel futtatni.

A kezdeti skill készlet olyan dolgokat tartalmaz majd, mint egy ötlet strukturált PRD-vé alakítása, egy PRD felosztása konkrét GitHub issue-kra, egy adott modul architektúrájának javítása a többi kóddal való konzisztencia érdekében, az AGENTS.md és az ARCHITECTURE.md sablonjainak generálása egy új projekthez, valamint átadási jegyzetek készítése, hogy egy csapattárs agentje pontosan ott tudja folytatni, ahol a tied abbahagyta.

Ezek a skilletek marketingfelületek is, nem csak termékfunkciók. Egy skill, ami 30 másodperc alatt lenyűgöző eredményt produkál, pontosan az a fajta dolog, amit a fejlesztők megosztanak egymással.

### A PR Queue

A CODECT egy nézetben mutatja a csapat nyitott pull requestjeit, azzal a kontextussal együtt, hogy mit hozott létre az agent, és hogyan viszonyul ez a kódbázis többi részéhez. Egy PR átnézése opcionálisan elindíthat egy konzisztencia-ellenőrzést — egy agent-paszt, ami összeveti az új kódot a közös szabályokkal és az architektúrával, még mielőtt egy ember rápillantana.

---

## A Felület

A CODECT terminálból indított böngészős alkalmazásként fut, hasonlóan ahhoz, ahogy a Paperclip működik. A fejlesztők egyetlen parancsot futtatnak a terminálban, és megnyílik a CODECT ablak a böngészőben. Nincs telepítővarázsló, nincs semmiről sem konfigurálni való account, nincs új szerkesztő, amit meg kellene tanulni. Csatlakozik a GitHubhoz, beolvassa a repositoryt, és egy percen belül használható.

A felület gyorsnak, minimalnak és technikusnak érzi magát — fejlesztőknek készül, nem projektmenedzsereknek. Az awareness layer a vizuális középpont, egy élő térképen mutatva, ki mit csinál éppen a kódbázisban.

---

## A Technikai Alap

A CODECT a GitHub CLI-re és a GitHub API-ra épül a repository és issue kezeléshez, egy session regisztrációs rendszerre, ami nyomon követi az aktív agent hatóköröket a csapat tagjai között, egy megosztott kontextuális rétegre, ami beolvassa és felszínre hozza az AGENTS.md-t, az ARCHITECTURE.md-t és a types/ mappát, valamint egy skill végrehajtó motorra, ami automatikusan beinjektálja a projekt kontextusát az előre definiált AI munkafolyamatokba.

---

## Jövőkép

Ha a CODECT megtalálja a közönségét, két természetes irányban növekedhet.

Az első a valamivel nagyobb csapatok kiszolgálása — öt-tíz fejlesztő —, ahol a koordinációs probléma még élesebb, és a fizetési hajlandóság is magasabb.

A második az oktatás. A CODECT felhasználóinak nagy része olyan vibecoder, aki elég mélyen szeretné érteni, amit épít, hogy jobban csinálja. A CODECT fókuszált, gyakorlati kurzusokat kínálhatna az indie SaaS fejlesztés szempontjából legfontosabb technológiákról — TypeScript, JavaScript, Electron, és az AI agentekkel való hatékony munkavégzés alapjai. Ez a CODECT-et eszközből közösséggé és márkává alakítja.

---

## Miért érdemes megépíteni a CODECT-et

A kollaboratív AI fejlesztésben a fegyelem hiánya nagyobb probléma, mint az eszközök hiánya. A csapatok nem azért vallanak kudarcot, mert rosszak az eszközök, hanem azért, mert senki nem állította be a közös szabályfájlt, senki nem definiálta előre az interface-eket, és senki nem tudta, mit csinál a másik agentje, mire már késő volt. A CODECT automatikussá teszi a fegyelmet. Ez az a struktúra, ami lehetővé teszi, hogy egy kétfős indie csapat AI agentekkel úgy építsen, mintha alaposan végiggondolta volna — még akkor is, ha gyorsan haladnak.
