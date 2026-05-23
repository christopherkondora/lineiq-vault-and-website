# Technikai SEO — 2026

A technikai SEO a rangsorihoz szükséges, de nem elégséges feltétel. Ha technikailag nem megfelelő az oldal, a legjobb tartalom sem rangsorol. Ha technikailag tökéletes, de a tartalom gyenge — szintén nem rangsorol. A technikai alap a minimum belépési feltétel.

---

## Core Web Vitals — 2026-os küszöbök

Google 2024 óta a Core Web Vitals mérőszámait valódi rangsorolási jelként használja. Versengő piacon tiebreaker: ha két oldal hasonló minőségű tartalommal bír, a gyorsabb és stabilabb oldal nyeri a pozíciót.

| Metrika | Mit mér | "Jó" küszöb | "Javítandó" | "Rossz" |
|---|---|---|---|---|
| **LCP** (Largest Contentful Paint) | Betöltési teljesítmény | <2.0 mp | 2.0–4.0 mp | >4.0 mp |
| **INP** (Interaction to Next Paint) | Interaktivitás | <200 ms | 200–500 ms | >500 ms |
| **CLS** (Cumulative Layout Shift) | Vizuális stabilitás | <0.1 | 0.1–0.25 | >0.25 |

**Valóság 2026-ban:** a weboldalak 53%-a nem éri el a "jó" küszöböt — ezek az oldalak 8-35% forgalmat és konverziót veszítenek. Az 1. pozícióban lévő oldalak 10%-kal nagyobb valószínűséggel teljesítik a Core Web Vitals elvárásokat, mint a 9. pozícióban lévők.

**Mérés:** Google PageSpeed Insights (lab adat), Google Search Console Core Web Vitals report (field adat — ezt használja a Google).

---

## Mobile-First indexálás

Google 2024 óta kizárólag a mobilos verziót indexeli. A desktop verzió nem számít az indexáláshoz — csak a mobilos felhasználói élmény. Elvárások:

- Responsive design — nem külön mobil subdomain
- Azonos tartalom desktop és mobil verzión
- Gyors mobilos betöltés (LCP < 2.0 mp mobilon is)
- Kattintható elemek legalább 48px méretben
- Viewport meta tag minden oldalon

---

## Crawlability és indexálhatóság

Ha a Google bot nem tud befutni egy oldalt, az az oldal nem rangsorol — egyszerű.

**Ellenőrzési lista:**
- `robots.txt` — ne tiltsa le az értékes oldalakat
- `sitemap.xml` — legyen friss, automatikusan generált (WordPress: Rank Math / Yoast; Next.js: next-sitemap)
- Canonical tagek — duplicate content elkerülése (pl. URL paraméterek, www vs. non-www)
- `hreflang` — ha több nyelvű oldal (pl. magyar + angol verzió)
- Redirect lánc-ellenőrzés — max 1 redirect per URL, ne legyenek körkörös redirectek
- 404 kezelés — releváns 404 oldal és törött linkek javítása

---

## HTTPS és biztonság

HTTPS 2026-ban nem rangsorolási előny — hanem kötelező minimum. HTTP oldal automatikusan rangsorolási hátrányt kap. Mellékesen: a modern böngészők "Nem biztonságos" figyelmeztetést mutatnak HTTP oldalakon, ami konverziót ront.

---

## Struktúrált URL-struktúra

Tiszta, logikus, leíró URL-ek:
- `/blog/seo-alapelvek-2026` — jó
- `/p?id=4827&cat=3` — rossz
- Kisbetűk, kötőjel az elválasztó (nem aláhúzás)
- Rövid, leíró szegmensek

---

## Oldal architektúra és belső linkelés

A site architecture jelzi a Google-nak, hogy mely oldalak fontosak. Minél kevesebb kattintás egy oldaltól a főoldalig, annál fontosabbnak tartja a Google azt az oldalt.

- Fontos oldalak: max 3 kattintásra a főoldaltól
- Belső linkelés: contextual linkek a tartalomból (nem csak navigáció)
- Breadcrumb navigáció: UX + crawl signal

---

## Technikai SEO eszközök

| Eszköz | Funkció | Ár |
|---|---|---|
| Google Search Console | Crawl hibák, index lefedettség, Core Web Vitals | Ingyenes |
| Google PageSpeed Insights | LCP, INP, CLS mérés | Ingyenes |
| Screaming Frog SEO Spider | Teljes site audit (500 URL ingyenes) | Ingyenes / £259/év |
| Ahrefs Webmaster Tools | Saját oldal technikai audit | Ingyenes |
| Schema Markup Validator | Schema helyességének ellenőrzése | Ingyenes |

---

## Bot-menedzsment — AI korszakban kritikus

Az AI keresők saját crawlereket futtatnak, amelyeket a robots.txt-ben külön kezelni kell:

| Bot neve | Üzemeltető | Mit csinál | Ajánlás |
|---|---|---|---|
| `OAI-SearchBot` | OpenAI | ChatGPT valós idejű keresés | **Engedélyezni** |
| `GPTBot` | OpenAI | Alap modell tanítási adat | Tiltható, ha nem akarunk tanítóadat lenni |
| `GoogleBot` | Google | Index + AI Overviews | Engedélyezni |
| `PerplexityBot` | Perplexity | Perplexity AI keresés | Engedélyezni |
| `Bingbot` | Microsoft | Bing + Copilot | Engedélyezni |

**Alapszabály:** Az OAI-SearchBot engedélyezése kötelező, ha ChatGPT-ben is meg akarunk jelenni.

---

## Next.js specifikus technikai SEO

LineiQ weboldalát és az ügyféloldalak egy részét Next.js-ben fejleszti a csapat.

- **SSG vagy SSR kötelező** — Next.js client-only SPA nem indexálható megfelelően. Ez AI botokra különösen igaz: az `OAI-SearchBot` és `PerplexityBot` nem futtatnak komplex JavaScriptet, a tartalomnak az első HTML payloadban kell lennie
- **`next-sitemap`** — automatikus sitemap generálás
- **`next/image`** — automatikus kép-optimalizálás, lazy loading, AVIF/WebP
- **`next/font`** — font-optimalizálás (layout shift elkerülése)
- **Metadata API** (`generateMetadata`) — minden oldalon egyedi title, description, OG tagek
- **JSON-LD schema** — `<script type="application/ld+json">` blokkok minden oldalon
- **`<link rel="canonical">`** — canonical tag minden oldalon

---

## Mit jelent ez a LineiQ számára

A LineiQ weboldal (Next.js) induláskor teljesíti ezeket, különben a prémium pozicionálás hiteltelen. Ha egy brandépítő ügynökség weboldalának gyenge a technikai SEO-ja, az ügyfél jogosan kérdőjelezi meg a kompetenciát. A weboldal maga a legfőbb portfolio-elem.

Ügyfélmunkában: a technikai SEO audit az alap setup csomag első deliverable-je kell legyen.
