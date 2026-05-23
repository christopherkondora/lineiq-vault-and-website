# Session összefoglaló — 2026-05-20

**Téma:** LineiQ weboldal architektúra kidolgozása (grill session)

---

## Mit csináltunk

**Vault dátumhiba javítva.** Minden jövőre mutató mérföldkő frissítve 2025 → 2026-ra (cégalapítás, Q3/Q4 célok, weboldal indulás). Az érintett fájlok: `home.md`, `weboldal.md`, `lineiq_fundamentum.md`, `vallalati_kultura.md`. A 2027-es mérföldkő (Miért? brand) is helyesbítve a fundamentumban.

**Weboldal architektúra teljes körűen kidolgozva.** 17 kérdéses grill session keretében letisztázva a teljes struktúra. Dokumentálva: `projects/lineiqgroup.com/weboldal_architektura.md`.

**Kova pontosítva.** A Kova nem kurzusplatform hanem kurzusépítő B2B szolgáltatás — ez korábban nem volt egyértelműen rögzítve.

**LineiQ Academy elkülönítve.** Önálló subdomain (`academy.lineiqgroup.com`), saját Next.js app, Supabase Auth, Stripe. Tartalomfejlesztési módszertan: kutatás → NotebookLM szintézis → belső elsajátítás → kurzus.

---

## Fontosabb döntések

- Navigáció: Főoldal · Munkáink · Mit nyújtunk? · Rólunk · Kapcsolat · Academy
- Rólunk: hub oldal → két kártya: Elveink és kultúránk + Akikre felnézünk
- Client Portal: csak aktív ügyfeleknek, nem indexelve, footer link — Áron nyílt regisztrációs ötlete elvetve
- Application Center: ATS állásjelentkezőknek, nem indexelve, footer link
- Admin panel: egységes, három divízió (Clients / Applicants / Academy)
- Kapcsolat: kurált intake form, kötelező cégnév mező

---

## Következő lépés

- Kapcsolat form mezői Áronnal egyeztetni
- Akikre felnézünk teljes lista összeállítása
- Weboldal oldalstruktúra alapján komponensek tervezése / meglévők refaktorálása
- Academy kurzuskategóriák véglegesítése

## Megjegyezni

A `projects/lineiqgroup.com/weboldal_architektura.md` az egyetlen forrás a weboldal architektúrához. Ha bármilyen strukturális döntés változik, ezt a fájlt kell frissíteni.

A meglévő `Manifesto` komponens (`lineiq/web`) marad a főoldalon — az Elveink aloldal a mélyebb tartalom, a Manifesto a teaser.

A `vallalati_kultura.md` az Elveink oldal tartalmi alapja, de a weboldal kurált, rövidebb verziót kap — nem az operatív dokumentumot.
