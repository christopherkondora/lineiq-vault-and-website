# Deviza és külföldi fizetések — Wise, Revolut, Stripe, SEPA

## Miért kell devizaszámla a LineiQ-nak

A LineiQ bevételei várhatóan forintban érkeznek az egészségügyi ügyfelektől, de a SaaS termékek (Klient, CODECT) eleve külföldi piacokra is tervezett termékek. A Stripe payment gateway-en keresztüli befizetések eurós és más devizás összegeket is hoznak. Ha külföldi ügyfél SEPA átutalással fizet, arra euró számlaszám kell. Ezért a Kft-nek EUR devizaszámlára szüksége lesz.

## Wise Business

**Státusz:** Nem felel meg az Art. 114. §-ának — nem lehet az egyetlen belföldi számla.

**Díjak:** 18 910 Ft egyszeri számlanyitási díj, utána nincs havi díj. 40+ devizában tart egyenleget, valós középárfolyamon vált (kis százalékos díjjal). SEPA átutalások belföldön is működnek.

**Mikor érdemes:** Ha a LineiQ rendszeresen kap külföldi fizetéseket, és el akarja kerülni a hagyományos banki árfolyam-felárakat. Pl. külföldi partnerektől, vagy ha osztrák piacra is terjeszkednek. Stripe-tól EUR-ban érkező összegek is tárolhatók és konvertálhatók kedvezőbb árfolyamon.

**Nem javasolt induló évben:** Az első évben az egészségügyi ügyfelek valószínűleg forintban fizetnek. Wise nyitása elhalasztható a tényleges devizaforgalom indulásáig.

## Revolut Business

**Státusz:** Nem felel meg az Art. 114. §-ának — kiegészítő számla. 2026. március 17-től a Revolut a magyarországi ügyfeleket fokozatosan helyi fióktelepe alá helyezi, és elérhető lesz a magyar belföldi forint számlaszám is — de ez ettől még nem teszi kötelező belföldi számlává.

**Díjak:**
- Basic: 3 800 Ft/hó
- Grow: 10 500 Ft/hó
- Scale: 35 000 Ft/hó

**Kulcselőnyök:** 28 devizanem, kedvező átutalási díj (70 Ft/átutalás a legjobb csomagnál), fizikai és virtuális kártyák, csapattagoknak extra kártyák, ingyenes devizaváltás limitig. Alkalmas külföldi szállítók kifizetésére, devizás számlák fogadására.

**Korlátok:** Angol nyelvű ügyfélszolgálat. Nincs hitelezhető egyenleg. Adókat belföldi számláról kell fizetni. Készpénzbefizetés nem lehetséges.

**LineiQ ajánlás:** Revolut Business Basic (3 800 Ft/hó) érdemes belépési pont, ha devizaforgalom indul. Az alap csomag is elegendő a kezdeti külföldi kifizetések kezeléséhez.

## Gránit Bank EUR devizaszámla

Ez a legegyszerűbb megoldás a LineiQ számára: a fő Gránit Bank forint számlához hozzányitni az EUR devizaszámlát. Ugyanott vezetve, egy bank, egy belépés, egyszerű belső átváltás. A devizaszámla havi díja 2026. június 30-ig ingyenes — ha előtte nyitnak, ez is kedvező.

**Devizaszámla díjak (Gránit):** Bankfiókban készpénzfelvétel 1,20% (min. 14,4 EUR). SEPA beérkezés és elektronikus utalás díjai a kondíciós listában találhatók — a Q3 alapítás előtt pontosítandó.

## Stripe és bankszámla kapcsolata

A Stripe fizetési gateway forint és euró kifizetéseket is tud teljesíteni. Beállítható, hogy mikor és melyik bankszámlára utalja a bevételt (napi, heti, havi automatikus, vagy manuális). Ha a Kft-nek van EUR bankszámlája, a Stripe euróban utálhat — nincs felesleges konverzió. Ha csak forint számla van, a Stripe maga konvertál, ami plusz díjjal jár.

Ajánlott konfiguráció: Stripe → eurós kifizetések → Gránit Bank EUR devizaszámla, forintos kifizetések → Gránit Bank forint számla.

## SEPA fogadás

SEPA átutalás fogadásához euró IBAN szükséges. A Gránit Bank EUR devizaszámlájához tartozik euró IBAN-szám, amin fogadni lehet SEPA átutalásokat. Ez elegendő az európai ügyfelektől és partnerektől érkező fizetések fogadásához.

## Döntési logika LineiQ-nak

Induló évben (2026 Q3–Q4): Gránit forint + Gránit EUR devizaszámla. Ha külföldi ügyfelek vagy Stripe devizaforgalom megindul, ezek elegendők. Ha a devizakonverziós igény nő, és az árfolyam-felár érzékelhető lesz, akkor érdemes Wise Business-t nyitni kiegészítőként. Revolut Business akkor válik relevánssá, ha csapattagoknak is kell vállalati kártya, vagy külföldi szállítókat kell rendszeresen fizetni.
