# Session összefoglaló — 2026-05-23

**Téma:** Modern SEO és AI keresőoptimalizálás research — LineiQ és ügyfélmunka számára

---

## Mit csináltunk

Teljes SEO tudásbázist építettük fel a `wiki/seo/` mappában. A research alapja: 8 párhuzamos WebSearch lekérdezés (modern SEO 2026, GEO/AEO, top szakértők, magyar piac, budget eszközök, Core Web Vitals, topical authority, szakértői elvek). Párhuzamosan létrehoztuk a LineiQ — Modern SEO és AI keresőoptimalizálás 2026 NotebookLM notebookot is 12 ready forrással.

**Létrehozott fájlok:**
- `wiki/seo/index.md` — gyors referencia tábla és navigáció
- `wiki/seo/01_modern_seo_alapelvek.md` — E-E-A-T, zero-click világ, intent-alapú SEO
- `wiki/seo/02_ai_seo_geo_aeo.md` — GEO/AEO implementáció, schema markup, AI hivatkozhatóság
- `wiki/seo/03_technikai_seo.md` — Core Web Vitals, Next.js specifikus SEO, crawlability
- `wiki/seo/04_topikalis_tekintely.md` — content cluster modell, belső linkelés, pillar stratégia
- `wiki/seo/05_szakertok_elvei.md` — 10 szakértő szintetizált elvei + közös elvrendszer
- `wiki/seo/06_eszkozok.md` — ingyenes stack + fizetős tier összehasonlító táblával

## Session folytatás (2026-05-23 második rész)

A Gemini Pro subscription aktiválása után a NotebookLM research teljesen lefutott:
- 5 deep research query, összesen 289 ready forrás
- `research_study_guide.md` legenerálva és letöltve (princeton GEO keretrendszer, magyar piac adatai)
- `research_briefing.md` legenerálva és letöltve (platform-specifikus citációs adatok, 90 napos roadmap)

**Frissített fájlok:**
- `02_ai_seo_geo_aeo.md` — Princeton GEO számok (+40%/+37%/+30%), platform-specifikus citációs adatok, fan-out optimalizálás
- `03_technikai_seo.md` — bot-menedzsment tábla (OAI-SearchBot vs GPTBot), SSR + AI bot megjegyzés
- `07_magyar_piac.md` — új fájl: ragozó nyelv, hangalapú keresés, lokális SEO, árazás, 90 napos roadmap

Notebook ID: `01d53f62-00f4-45cb-9361-b0c5f153d1f0`

## Következő lépés

A `wiki/seo/` mappa kész, 8 fájl + 2 NotebookLM report. A következő lépés az implementáció:
1. LineiQ weboldal bot-menedzsment és schema markup — technikai minimum indulás előtt
2. Answer Capsule-ök beépítése a weboldal kulcs oldalaira
3. SE Ranking $52/hó Q4 2026-ra az ügyfélmunkához

## Megjegyezni

A briefing doc 90 napos enterprise GEO roadmap-ja (`research_briefing.md` 7. szekció) közvetlenül felhasználható ügyfél onboarding anyagnak, kis módosítással. A platform-specifikus citációs adatok (ChatGPT: Wikipedia 47.9%, Reddit 11.3%; Perplexity: Reddit 46.7%) stratégiai döntést igényelnek: LineiQ-nak és ügyfeleinek Reddit és LinkedIn jelenlétre van szüksége az AI citációhoz.
