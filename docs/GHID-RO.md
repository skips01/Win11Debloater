# Ghid de utilizare (Romana)

Scripturi de debloat si optimizare pentru Windows 11, cu 3 profiluri:

| Profil | Pentru cine |
|---|---|
| **Gaming** | PC desktop de gaming cu SSD (ex. i5-12400F / RTX 3060 Ti / 32GB RAM) |
| **Laptop** | Orice laptop. Nu umbla la planul de energie, baterie sau temperaturi |
| **Low-spec** | PC-uri vechi sau slabe (4-8GB RAM, HDD) |

Lista completa a modificarilor: [TWEAKS.md](TWEAKS.md).

---

## Inainte de rulare (o singura data)

**Verifica System Protection pe C:**
1. Apasa Win, scrie "Create a restore point", deschide-l.
2. In tab-ul "System Protection", la drive-ul C: trebuie sa scrie "On".
3. Daca scrie "Off": selecteaza C: > Configure... > "Turn on system protection" > Apply > OK.

Scriptul incearca sa-l activeze singur, dar e bine sa verifici.
Nu mai e nevoie sa rulezi manual comanda pentru limita de 24h: scriptul o face automat.

---

## Cum rulezi

1. Pe GitHub: butonul verde **Code** > **Download ZIP**, apoi **extrage** arhiva (nu rula din ZIP).
2. Dublu-click pe **`START-HERE.bat`** si accepta cererea de administrator.
   Daca apare "Windows protected your PC": **More info > Run anyway**.
3. Alege intai **Preview** (4, 5 sau 6) ca sa vezi ce se schimba. In modul preview nu se modifica nimic.
4. Alege profilul (1, 2 sau 3) si asteapta 1-3 minute.
5. **Restarteaza PC-ul** (obligatoriu ca planul de energie, HAGS si restul sa se aplice complet).

Poti rula si direct scripturile din folderele `gaming-highend`, `laptop-balanced`, `low-spec`.

---

## Ce se intampla la fiecare rulare

1. Se creeaza un **restore point** si se **verifica** ca a fost creat. Daca nu reuseste, te intreaba inainte sa continue.
2. Inainte de prima modificare, valoarea originala e salvata in `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Totul se scrie si intr-un log in `C:\ProgramData\WinDebloatToolkit\logs\`.

Scriptul e sigur de rulat de mai multe ori: valorile originale din backup nu se suprascriu.

---

## Daca vrei sa anulezi

- **Revert** (meniul 7, 8 sau 9, sau `Revert-<profil>.bat`): pune inapoi exact valorile tale de dinainte, din backup.
- **System Restore**: Win + R, scrie `rstrui`, Enter, alege restore point-ul `WinDebloatToolkit before ...`.
- **Aplicatiile sterse** nu pot fi reinstalate automat de Revert. Revert-ul iti afiseaza lista lor; le reinstalezi din Microsoft Store daca le vrei (sau folosesti System Restore).

---

## Optiuni avansate

```bat
gaming-highend\Optimize-Gaming.bat -DryRun              :: doar arata ce s-ar schimba
gaming-highend\Optimize-Gaming.bat -Skip network.nagle  :: sare peste tweak-ul de retea
gaming-highend\Optimize-Gaming.bat -Skip input          :: lasa accelerarea mouse-ului cum e
```

---

## Note importante

- **Efectele vizuale** nu cresc FPS-ul in jocuri, doar fac desktop-ul sa para mai rapid. Fonturile raman netede (ClearType).
- **SysMain/Superfetch** e oprit doar pe Low-spec. Pe un SSD, oprirea lui nu aduce niciun beneficiu.
- **Low-spec sterge componentele Xbox**: Game Bar si logarea Xbox in unele jocuri Game Pass (Forza etc.) nu mai merg. Daca le folosesti, alege profilul Laptop sau ruleaza cu `-Skip apps.bloatware`.
- **Tweak-ul de retea (Nagle)** se aplica doar pe placile de retea fizice (Ethernet/Wi-Fi), nu pe Docker/WSL/VPN.
- **Hibernarea** se opreste doar pe desktop-uri (pe laptop e sarita automat).
- Dupa rulare, Edge si Settings pot arata "Some settings are managed by your organization". E normal, dispare dupa Revert.
- Nu se atinge: Windows Update, Defender, firewall, drivere, Microsoft Store.
