# Session összefoglaló — 2026-05-22

**Téma:** Bankszámla lehetőségek LineiQ Kft számára — magyar piaci kutatás

---

## Mit csináltunk

Mélykutatást végeztünk a magyarországi Kft-k számára nyitható vállalkozói bankszámla lehetőségekről. NotebookLM notebook építve 45+ forrással, 2 magyar nyelvű report generálva, WebSearch/WebFetch-szel kiegészítve a szintézist.

**Létrehozott fájlok:**
- `wiki/bankszamla/index.md` — gyors referencia tábla, ajánlott kombináció, döntési státusz
- `wiki/bankszamla/01_jogi_keretek.md` — kötelező belföldi számla törvényi háttere, Wise/Revolut korlátai
- `wiki/bankszamla/02_bankok_osszehasonlitas.md` — 6 bank részletes összehasonlítása, 2026-os díjemelések
- `wiki/bankszamla/03_digitalis_neobankszamlak.md` — BinX vs. Gránit Bank elemzés
- `wiki/bankszamla/04_deviza_kulfoldi_fizetesek.md` — Wise Business, Revolut Business, Stripe, SEPA logika
- `wiki/bankszamla/05_szamlanyitas_folyamata.md` — szükséges dokumentumok, határidők, buktatók
- `wiki/bankszamla/research_study_guide.md` — NotebookLM study guide (magyar)
- `wiki/bankszamla/research_briefing.md` — NotebookLM briefing doc (magyar)

**NotebookLM notebook:** "LineiQ — Bankszámla lehetőségek Kft 2026" — ID: `1c8c922d-067f-4df3-8137-7001b36f31be`

## Legfontosabb megállapítások

**Jogi alap:** Art. 114. § (1) bek. — Kft-nek kötelező legalább egy belföldi pénzforgalmi számla. Cégbejegyzéstől számított 15 napon belül kell nyitni. Wise és Revolut önmagában nem felel meg. NAV felé adófizetés csak belföldi számláról lehetséges (mulasztási bírság: max. 500 000 Ft).

**Ajánlott kombináció:** Gránit Bank Alapszámla 2 (0 Ft/hó, EUR devizaszámla is van) + opcionálisan Revolut Business Basic (3 800 Ft/hó, devizaforgalomhoz).

**BinX korlát:** Új vállalkozás első bankszámlájaként nem nyitható — kizárt a LineiQ indulásakor.

**2026-os díjemelések:** CIB, Erste, K&H, MBH, Raiffeisen, UniCredit, Oberbank mind emelt 4,4%-ot. OTP, Gránit, MagNet, BinX nem emelt.

## Következő lépés

Q3 2026 Kft alapítással párhuzamosan: Gránit Bank Alapszámla 2 + EUR devizaszámla megnyitása Videóbankon keresztül. Határidő: bejegyzéstől 10 napon belül (biztonsági tartalékkal).

## Megjegyezni

A BinX első vállalkozói bankszámlaként való kizárása fontos korlát — ne nyissák BinX-szel az induló bankszámlát. A Gránit Bank devizaszámlájának ingyenessége 2026. június 30-ig tart, de ha júliusban alapítanak, ez az akció valószínűleg lejár — pontosítandó Gránittal. A Wise Business nyitása elhalasztható addig, amíg tényleges devizaforgalom nem indul (külföldi ügyfél, SaaS bevétel Stripe-on).
