# Használati útmutató (Magyar)

> Ezt az útmutatót mesterséges intelligencia fordította. Kétség esetén az [angol README](../../README.md) a mérvadó. A javításokat szívesen fogadjuk.

Felesleges elemeket eltávolító (debloat) és optimalizáló szkriptek Windows 11-hez, 3 profillal:

| Profil | Kinek |
|---|---|
| **Gaming** | SSD-s asztali gamer PC (pl. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Bármilyen laptop. Az energiasémához, akkumulátorhoz és hőmérséklethez nem nyúl |
| **Low-spec** | Régi vagy gyenge gépek (4-8 GB RAM, HDD) |

Az összes módosítás listája: [TWEAKS.md](../TWEAKS.md)

---

## Futtatás előtt (egyszer)

1. Nyomd meg a Win billentyűt, írd be: "Visszaállítási pont létrehozása", és nyisd meg.
2. A "Rendszervédelem" lapon a C: meghajtónál "Bekapcsolva" kell, hogy álljon.
3. Ha "Kikapcsolva": jelöld ki a C:-t > Konfigurálás... > "Rendszervédelem bekapcsolása" > Alkalmaz > OK.

A szkript megpróbálja magától bekapcsolni, de érdemes ellenőrizni.

---

## Futtatás

1. GitHubon: zöld **Code** gomb > **Download ZIP**, majd **csomagold ki** az archívumot (ne a ZIP-ből futtasd).
2. Kattints duplán a **`START-HERE.bat`** fájlra, és engedélyezd a rendszergazdai jogot. Ha megjelenik "A Windows megvédte a számítógépet": **További információ > Futtatás mindenképp**.
3. Először válaszd a **Preview** opciót (4, 5 vagy 6), hogy lásd, mi fog változni. Az előnézet semmit nem módosít.
4. Válaszd ki a profilodat (1, 2 vagy 3), és várj 1-3 percet.
5. **Indítsd újra a gépet**, hogy minden változás érvénybe lépjen.

A `gaming-highend`, `laptop-balanced` és `low-spec` mappák szkriptjeit közvetlenül is futtathatod.

---

## Mi történik minden futtatáskor

1. Létrejön egy **visszaállítási pont**, és a szkript **ellenőrzi**, hogy tényleg elkészült. Ha nem sikerül, folytatás előtt rákérdez.
2. Az első módosítás előtt az eredeti érték mentésre kerül ide: `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Minden egy naplófájlba is kerül: `C:\ProgramData\WinDebloatToolkit\logs\`.

Többször is biztonságosan futtatható: a mentésben lévő eredeti értékek sosem íródnak felül.

---

## Visszavonás

- **Revert** (7., 8. vagy 9. menüpont, vagy `Revert-<profil>.bat`): pontosan visszaállítja a korábbi értékeidet a mentésből.
- **Rendszer-visszaállítás**: Win + R, írd be: `rstrui`, Enter, válaszd a `WinDebloatToolkit before ...` pontot.
- Az **eltávolított alkalmazásokat** a Revert nem tudja újratelepíteni. A Revert kiírja a listát; amelyikre szükséged van, telepítsd újra a Microsoft Store-ból (vagy használd a rendszer-visszaállítást).

---

## Haladó beállítások

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: csak megmutatja, mi változna
- `-Skip network.nagle`: kihagyja a hálózati beállítást
- `-Skip input`: érintetlenül hagyja az egérgyorsítást

---

## Fontos tudnivalók

- A **vizuális effektek** nem növelik az FPS-t játékokban; csak az asztal tűnik gyorsabbnak. A betűk simák maradnak (ClearType).
- A **SysMain/Superfetch** csak Low-spec profilban kapcsol ki. SSD-n a kikapcsolása nem hoz előnyt.
- **A Low-spec eltávolítja az Xbox-összetevőket**: a Game Bar és az Xbox-bejelentkezés egyes Game Pass játékokban (Forza stb.) nem fog működni. Ha használod őket, válaszd a Laptop profilt, vagy futtasd `-Skip apps.bloatware` kapcsolóval.
- **A hálózati beállítás (Nagle)** csak fizikai adapterekre (Ethernet/Wi-Fi) vonatkozik, Docker/WSL/VPN adapterekre soha.
- A **hibernálás** csak asztali gépeken kapcsol ki (laptopokon automatikusan kimarad).
- Utána az Edge és a Gépházban megjelenhet: "Egyes beállításokat a szervezete kezel". Ez normális, és Revert után eltűnik.
- Soha nem módosítja: Windows Update, Defender, tűzfal, illesztőprogramok, Microsoft Store.
