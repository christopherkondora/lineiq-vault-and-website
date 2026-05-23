# Session összefoglaló — 2026-05-21

**Téma:** Főoldal refaktor PRD struktúrára és multi-page routing alapok

---

## Mit csináltunk

A weboldal átállt single-page anchor navigációról multi-page Next.js App Router alkalmazásra. A Navbar magyar route-okra váltott (Munkáink, Mit nyújtunk?, Rólunk, Kapcsolat, Academy mint external link az `academy.lineiqgroup.com`-ra), Next.js `Link`-kel és prefetch-csel. Négy stub aloldal készült közös `Placeholder` komponenssel, a Footer átkerült `layout.tsx`-be, hogy minden oldalon megjelenjen. A `SplashLink` mostantól belső route-okra Next `Link`-et használ, az anchor viselkedés változatlan.

A főoldal a PRD-ben rögzített hat szekciós struktúrára épült át, teljesen magyar copy-val: Hero ("Felejtsd el az átlagost. A megszokottat."), új Intro szekció, Work három kiemelt projektre szűkítve `/munkaink` CTA-val, új Process komponens (Setup + Retainer fázis két oszlopban) `/mit-nyujtunk` CTA-val, Manifesto magyar body szöveggel (Kranky és angol headline marad), és új CtaBlock a régi Contact helyén `/kapcsolat`-ra mutatva. A régi `Services` és `Contact` komponensek bent maradtak a repóban, de a főoldalból kivezetve. Build és lint zöld, mind a kilenc statikus oldal generálódik.

## Következő lépés

A `/munkaink` és `/mit-nyujtunk` aloldalak érdemi tartalmának kidolgozása — case study layout és setup/retainer részletes folyamat oldal. A `/kapcsolat` intake form mezőinek véglegesítése Áronnal továbbra is blokkoló az `IntakeFormStateMachine` implementáció előtt.

## Megjegyezni

A Hero második sorának italicizált alsora ("A megszokottat.") egy alternatív megfogalmazás az angol "Basic." helyett — a PRD csak a "Felejtsd el az átlagost" headline-t rögzítette, az alsor design döntésként került be. Ha nem jó, átírható egyetlen `Hero.tsx`-beli karakterláncon.

A `Services.tsx` és `Contact.tsx` orphan állapotban maradt — nem importálja semmi, törölhetők, ha biztos, hogy nem kellenek a jövőbeli aloldalakhoz.
