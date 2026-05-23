# Session összefoglaló — 2026-05-22

**Téma:** Gránit Bank mélyebb kockázatelemzése — NER-kapcsolat, tőzsdei helyzet, betétvédelem

---

## Kontextus

A korábbi bankszámla-research a Gránit Bankot jelölte meg fő ajánlásként. A felhasználó aggodalma: a bank NER-es kezekben van (Tiborcz István), a részvény kb. 5 000 Ft-ot esett az utóbbi fél évben, és nem akar kockázatos bankban számlát nyitni.

---

## Mit csináltunk

5 WebSearch lekérdezés + NotebookLM mélykutatás (142 forrás, 3 deep research query), 2 magyar nyelvű report generálva.

**Létrehozott fájlok:**
- `wiki/granit_bank_kockazat/index.md` — gyors referencia, kulcsadatok
- `wiki/granit_bank_kockazat/01_tulajdonosi_struktura.md` — Tiborcz/BDPST/Hegedűs viszonyrendszer, NER-kapcsolat mélysége
- `wiki/granit_bank_kockazat/02_tozsde_es_arfolyam.md` — részvényesés okai, NER-tőzsde összefüggés, piaci reakciók
- `wiki/granit_bank_kockazat/03_mnb_vizsgalat_penzugyi_helyzet.md` — MNB bírság részletek, tőkemegfelelés, NPL ráta
- `wiki/granit_bank_kockazat/04_ugyfel_kockazat_es_dontes.md` — döntési keretrendszer, ajánlás
- `wiki/granit_bank_kockazat/research_briefing.md` — NotebookLM briefing doc (magyar)
- `wiki/granit_bank_kockazat/research_study_guide.md` — NotebookLM study guide (magyar)

**NotebookLM notebook:** "LineiQ — Gránit Bank kockázatelemzés 2026" — ID: `def1a9bb-bb84-4289-9d9b-894526bd4525`

---

## Legfontosabb megállapítások

**NER-kapcsolat megerősítve:** Tiborcz István ~43,2% (BDPST Zrt.), Orbán Viktor veje. A bank 2021-ben lett NER-közelinek tekinthető, amikor Tiborcz megvette a többséget Hegedűs Évától.

**Tőzsdei helyzet:** A 2024 novemberi BÉT-bevezetés óta tartósan a célárak alatt mozog a részvény. A 2026. április 12-i Tisza-győzelem (kétharmados) napján Gránit -4,86%, de az Opus Global -18,37%, 4iG -18,71%. Az esés politikai természetű, nem fundamentális.

**Pénzügyi stabilitás erős:**
- Tőkemegfelelés: 17,3% (szabályozói minimum felett)
- NPL ráta: **0,03%** (piaci átlag töredéke)
- 2025 nettó nyereség: **19 Mrd Ft** (rekordév)
- OBA betétgarancia: 100 000 euróig (kb. 40M Ft)

**MNB bírság (2025. márc.):** 49M Ft — vállalatirányítás + hitelkockázat hiányosságok. MNB maga mondta: "nem veszélyezteti a bank biztonságos működését." Szimbolikus összeg.

**A bank álláspontja a választás után:** Hegedűs Éva szerint a Tisza-győzelem kedvező — uniós forrás, adócsökkentés, befektetői bizalom várható.

---

## Döntés

A Gránit Bankban nyitott vállalkozói számla **betétvédelmi és pénzügyi stabilitási szempontból biztonságos.** A kockázat reputációs (Orbán veje bankja) és jövőbeni fejlődési bizonytalanság — nem a pénz elvesztésének kockázata.

**Ajánlás:** Megnyitjuk Gránitban, de nem kizárólagosan. Ha a bank fejlődési üteme megtorpan, OTP-re vagy MagNet-re váltunk (pár hetes munka).

---

## Következő lépés

Q3 2026 Kft alapítással párhuzamosan: döntés a Gránit Bank vs. OTP kérdésben. Ha a reputációs szempont fontosabb, MagNet Bank a legtisztább alternatíva.
