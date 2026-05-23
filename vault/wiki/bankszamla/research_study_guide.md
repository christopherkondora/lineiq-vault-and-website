# LineiQ Vállalkozói és Pénzügyi Tanulmányi Útmutató

Ez a dokumentum a LineiQ-specifikus üzleti környezet – prémium brandépítő ügynökség és szoftverház – alapításához és működtetéséhez szükséges legfontosabb pénzügyi, jogi és banktechnikai ismereteket foglalja össze a rendelkezésre álló források alapján.

## 1. Üzleti Kontextus és Stratégiai Keretek

A vizsgált vállalkozás egy Szombathelyi székhelyű, két alapító által tulajdonolt Kft., amely KIVA (Kisvállalati Adó) alanyként működik. Tevékenysége kettős: prémium ügynökségi szolgáltatások és SaaS (Software as a Service) termékfejlesztés, elsősorban egészségügyi ügyfelek számára.

### Kulcsfontosságú adatok és döntési pontok:
*   **Adózási forma:** KIVA – előnyös a növekedés-orientált, magas személyi jellegű kifizetésekkel rendelkező cégeknek.
*   **Bevételi modell:** SaaS (Stripe integráció), ami folyamatos kártyás jóváírásokat és devizakezelési igényt generál.
*   **Piac:** Belföldi egészségügyi szektor és potenciális külföldi expanzió.

---

## 2. Jogi és Banktechnikai Kötelezettségek

A magyar jogszabályok (Art. 114. § (1)) értelmében a belföldi jogi személyeknek (így a LineiQ Kft.-nek is) **kötelező legalább egy belföldi pénzforgalmi számlával** rendelkezniük.

### Belföldi vs. Nemzetközi számlák (Wise/Revolut kérdéskör)
*   **Kötelezettség:** A cégnek rendelkeznie kell egy tradicionális magyarországi banknál vezetett számlával.
*   **Wise Business:** Bár biztosít „HU” kezdetű IBAN-számot és részt vesz a gyors utalási rendszerben, az adóhatóság álláspontja szerint önmagában nem váltja ki a belföldi pénzforgalmi számlanyitási kötelezettséget. Másodlagos számlaként azonban rendkívül költséghatékony (pl. Stripe kifizetések fogadására).
*   **Revolut Business:** Jelenleg nem ad belföldi forint számlaszámot, így a forint utalások nemzetközi tranzakciónak minősülhetnek, ami az utaló félnek költséges lehet.

---

## 3. Bankválasztási Ajánlás a LineiQ számára

A források elemzése alapján a LineiQ specifikus igényeihez (alapítói státusz, devizaigény, költséghatékonyság) az alábbi hibrid megoldás javasolt:

### Elsődleges belföldi számla: MBH Menedzser Számlacsomag
**Miért ezt ajánljuk?**
1.  **Alapítói fókusz:** Kifejezetten cégtulajdonosoknak és vezetőknek tervezték.
2.  **Költségmentesség:** 0 Ft-os havi számlavezetési díj elektronikus kivonattal, jóváírási feltétel nélkül.
3.  **Tranzakciós előnyök:** 50 000 Ft alatti eseti online forint utalások banki díja 0 Ft (csak a 0,45%-os állami illeték terheli, ha a csomag nem tartalmaz egyéb kedvezményt).
4.  **Presztízs:** Kedvezményes Mastercard Platinum kártya igényelhető (első évben 13 465 Ft), ami illeszkedik a prémium brandépítő imázshoz.

### Másodlagos számla: Wise Business (Devizaigény kielégítésére)
A Stripe-on keresztül érkező SaaS bevételek és a külföldi ügyfelek miatt elengedhetetlen egy rugalmas devizaszámla.
*   **Előnye:** Kedvező árfolyamú devizaváltás, egyszerű integráció a nemzetközi fizetési kapukkal.
*   **Költség:** Nincs havi díj, csak egyszeri nyitási költség merülhet fel.

---

## 4. Gazdasági Környezet és Határidők (2026)

A 2026-os év jelentős változásokat hoz a banki költségekben a vállalkozások számára:

| Esemény / Adat | Részletek |
| :--- | :--- |
| **Éves infláció (2025)** | 4,4% (ez a díjemelések alapja) |
| **Vállalati díjemelések** | 2026. április 1-től (CIB, K&H, MBH, Raiffeisen) |
| **Díjemelési bejelentés** | Legkésőbb 60 nappal a hatálybalépés előtt (február eleje) |
| **Tranzakciós illeték** | 0,45%, maximum 20 000 Ft utalásonként |
| **Lakossági moratórium** | 2026. június 30-ig (vállalkozásokra nem vonatkozik!) |

---

## 5. Rövid válaszok – Gyakorló kérdések

**1. Kérdés:** Kiválthatja-e a Wise Business számla a LineiQ Kft. kötelező magyarországi bankszámláját?
**Válasz:** Nem. A társas vállalkozásoknak kötelező legalább egy belföldi pénzforgalmi számlával rendelkezniük egy Magyarországon bejegyzett hitelintézetnél.

**2. Kérdés:** Milyen mértékű díjemelésre számíthat a cég 2026 tavaszán a legtöbb banknál?
**Válasz:** Legfeljebb az előző évi infláció mértékével, azaz 4,4%-kal emelkedhetnek a havi díjak és tranzakciós jutalékok.

**3. Kérdés:** Mi a fő különbség a Revolut és a Wise között a forint utalások fogadásakor?
**Válasz:** A Wise biztosít belföldi (HU IBAN) számlaszámot, így a forint utalások belföldinek minősülnek és azonnal teljesülnek, míg a Revolutnál ezek gyakran nemzetközi utalásként valósulnak meg.

**4. Kérdés:** Milyen kedvezményt kínál az MBH Menedzser csomag az online utalásokra?
**Válasz:** Az 50 000 Ft alatti eseti online forint átutalások banki díja 0 Ft.

---

## 6. Esszé témák a mélyebb elemzéshez

### A. A digitalizáció és a neobankok hatása a KKV-szektor költségeire
Elemezze, hogyan segítheti egy olyan neobank, mint a BinX vagy a Wise a LineiQ-hoz hasonló szoftverházak működését. Térjen ki a fix díjas (pl. BinX Early Bird 199 Ft) és a százalékos alapú modellek összehasonlítására a nemzetközi SaaS bevételek tükrében.

### B. Adózási és pénzügyi döntési pontok egy induló ügynökségnél
Vázolja fel a KIVA adózási forma és a prémium bankszámlacsomagok (pl. MBH Platinum kártya előnyei) közötti szinergiát. Hogyan befolyásolja a szombathelyi székhely és a külföldi ügyfélkör a bankválasztási kritériumokat?

---

## 7. Fogalomtár

*   **Art. 114. §:** Az adózás rendjéről szóló törvény azon szakasza, amely előírja a kötelező belföldi pénzforgalmi számlanyitást cégek számára.
*   **KIVA (Kisvállalati Adó):** Egy egyszerűsített adónem, amely kiváltja a társasági adót és a szociális hozzájárulási adót.
*   **SaaS (Software as a Service):** Szoftverszolgáltatás, ahol a bevétel általában előfizetéses rendszerben, gyakran Stripe-on keresztül érkezik.
*   **Tranzakciós illeték:** Az államnak fizetendő adó minden banki átutalás után, mértéke jelenleg 0,45%, de maximum 20 000 Ft.
*   **IBAN (International Bank Account Number):** Nemzetközi bankszámlaszám; a magyarországi számlák "HU" kezdetűek.
*   **Díjkorrekció:** A bankok azon joga, hogy az éves infláció mértékével automatikusan emeljék szolgáltatásaik díját.