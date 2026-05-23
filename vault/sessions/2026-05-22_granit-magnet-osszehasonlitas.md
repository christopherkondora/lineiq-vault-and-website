# Session összefoglaló — 2026-05-22

**Téma:** Gránit Bank vs. MagNet Bank vállalkozói számlacsomagok részletes összehasonlítása

---

## Mit csináltunk

WebSearch és WebFetch segítségével felgyűjtöttük a két bank összes vállalkozói számlacsomagjának konkrét díjait, feltételeit és forgalomküszöbeit. A meglévő bankszámla wikiben a MagNet Bank szekció nagyon hiányos volt — ez a session ezt töltötte ki.

Létrehozott output: `wiki/bankszamla/06_granit_vs_magnet.md` — teljes, önálló összehasonlítás táblázatokkal, valódi havi költségbecsléssel (8 utalás / 200 ezer Ft átlag), döntési mátrixszal és konkrét LineiQ ajánlással. A `02_bankok_osszehasonlitas.md` MagNet szekciója frissítve, az `index.md`-be belinkelve.

Kulcsszámok: Gránit Alapszámla 2 (0 Ft/hó, min. 250 Ft utalás), MagNet Mini (700 Ft/hó, min. 600 Ft utalás), MagNet Midi (5 000 Ft/hó — nullázható 3,5 M Ft forgalomnál, 0,15% min. 250 Ft), MagNet Lex (500 Ft/hó, 0,1% min. 100 Ft — de csak meghatározott TEÁOR-ra). Valódi havi terhelés (8 utalás, 200 eFt átlag): Gránit ~8 940 Ft, MagNet Mini ~10 450 Ft, MagNet Midi ~13 450 Ft.

## Következő lépés

Q3 2026 Kft-alapítás előtt letölteni a Gránit Bank aktuális hirdetményét (granitbank.hu/hirdetmenyek) és ellenőrizni, hogy az Alapszámla 2 valóban 0 Ft-os-e, ill. a kártyadíj és az EUR devizaszámla díja pontosan mi a júl. 1. utáni akció lejárta után.

## Megjegyezni

A MagNet Lex csomag (500 Ft/hó, 0,1% min. 100 Ft utalás) kiemelkedően jó — de csak jogi / könyvvizsgálói / adótanácsadói TEÁOR-ral jogosult rá a cég, és csak ha az elmúlt 6 hónapban nem volt MagNet vállalkozói ügyfél. LineiQ Kft esetén csak akkor releváns, ha az alapítás tartalmaz ilyen TEÁOR kódot mellé.

NotebookLM notebook, ahol bővíthető a kutatás: `1c8c922d-067f-4df3-8137-7001b36f31be` (LineiQ — Bankszámla lehetőségek Kft 2026).
