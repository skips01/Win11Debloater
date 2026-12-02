# Ghid de utilizare (Română)

> Ghid tradus cu ajutorul AI. Dacă ceva nu e clar, referința este [README-ul în engleză](../../README.md). Corecturile sunt binevenite.

Scripturi de debloat și optimizare pentru Windows 11, cu 3 profiluri:

| Profil | Pentru cine |
|---|---|
| **Gaming** | PC desktop de gaming cu SSD (ex. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Orice laptop. Nu umblă la planul de energie, baterie sau temperaturi |
| **Low-spec** | PC-uri vechi sau slabe (4-8 GB RAM, HDD) |

Lista completă a modificărilor: [TWEAKS.md](../TWEAKS.md)

---

## Înainte de rulare (o singură dată)

1. Apasă Win, scrie „Create a restore point” și deschide-l.
2. În tab-ul „System Protection”, la drive-ul C: trebuie să scrie „On”.
3. Dacă scrie „Off”: selectează C: > Configure... > „Turn on system protection” > Apply > OK.

Scriptul încearcă să-l activeze singur, dar e bine să verifici. Nu mai e nevoie să rulezi manual comanda pentru limita de 24h: scriptul o face automat.

---

## Cum rulezi

1. Pe GitHub: butonul verde **Code** > **Download ZIP**, apoi **extrage** arhiva (nu rula din ZIP).
2. Dublu-click pe **`START-HERE.bat`** și acceptă cererea de administrator. Dacă apare „Windows protected your PC”: **More info > Run anyway**.
3. Alege întâi **Preview** (4, 5 sau 6) ca să vezi ce se schimbă. În modul preview nu se modifică nimic.
4. Alege profilul (1, 2 sau 3) și așteaptă 1-3 minute.
5. **Restartează PC-ul** (obligatoriu ca toate modificările să se aplice complet).

Poți rula și direct scripturile din folderele `gaming-highend`, `laptop-balanced`, `low-spec`.

---

## Ce se întâmplă la fiecare rulare

1. Se creează un **restore point** și se **verifică** că a fost creat. Dacă nu reușește, te întreabă înainte să continue.
2. Înainte de prima modificare, valoarea originală e salvată în `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Totul se scrie și într-un log în `C:\ProgramData\WinDebloatToolkit\logs\`.

Scriptul e sigur de rulat de mai multe ori: valorile originale din backup nu se suprascriu.

---

## Dacă vrei să anulezi

- **Revert** (meniul 7, 8 sau 9, sau `Revert-<profil>.bat`): pune înapoi exact valorile tale de dinainte, din backup.
- **System Restore**: Win + R, scrie `rstrui`, Enter, alege restore point-ul `WinDebloatToolkit before ...`.
- **Aplicațiile șterse** nu pot fi reinstalate automat de Revert. Revert-ul îți afișează lista lor; le reinstalezi din Microsoft Store dacă le vrei (sau folosești System Restore).

---

## Opțiuni avansate

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: doar arată ce s-ar schimba
- `-Skip network.nagle`: sare peste tweak-ul de rețea
- `-Skip input`: lasă accelerarea mouse-ului cum e

---

## Note importante

- **Efectele vizuale** nu cresc FPS-ul în jocuri, doar fac desktop-ul să pară mai rapid. Fonturile rămân netede (ClearType).
- **SysMain/Superfetch** e oprit doar pe Low-spec. Pe un SSD, oprirea lui nu aduce niciun beneficiu.
- **Low-spec șterge componentele Xbox**: Game Bar și logarea Xbox în unele jocuri Game Pass (Forza etc.) nu mai merg. Dacă le folosești, alege profilul Laptop sau rulează cu `-Skip apps.bloatware`.
- **Tweak-ul de rețea (Nagle)** se aplică doar pe plăcile de rețea fizice (Ethernet/Wi-Fi), nu pe Docker/WSL/VPN.
- **Hibernarea** se oprește doar pe desktop-uri (pe laptop e sărită automat).
- După rulare, Edge și Settings pot arăta „Some settings are managed by your organization”. E normal, dispare după Revert.
- Nu se atinge: Windows Update, Defender, firewall, drivere, Microsoft Store.
