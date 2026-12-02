# Käyttöopas (Suomi)

> Tämä opas on käännetty tekoälyllä. Epäselvissä kohdissa [englanninkielinen README](../../README.md) on ratkaiseva. Korjaukset ovat tervetulleita.

Windows 11:n debloat- ja optimointiskriptit, joissa on 3 profiilia:

| Profiili | Kenelle |
|---|---|
| **Gaming** | Pöytäkoneen pelitietokone SSD-levyllä (esim. i5-12400F / RTX 3060 Ti / 32 Gt RAM) |
| **Laptop** | Mikä tahansa kannettava. Virrankäyttösuunnitelmaan, akkuun ja lämpötiloihin ei kosketa |
| **Low-spec** | Vanhat tai heikot koneet (4-8 Gt RAM, HDD) |

Täydellinen muutoslista: [TWEAKS.md](../TWEAKS.md)

---

## Ennen ajamista (kerran)

1. Paina Win, kirjoita "Luo palautuspiste" ja avaa se.
2. "Järjestelmän suojaus" -välilehdellä aseman C: kohdalla pitää lukea "Käytössä".
3. Jos siinä lukee "Ei käytössä": valitse C: > Määritä... > "Ota järjestelmän suojaus käyttöön" > Käytä > OK.

Skripti yrittää ottaa sen käyttöön itse, mutta tarkistaminen kannattaa.

---

## Näin ajat sen

1. GitHubissa: vihreä **Code**-painike > **Download ZIP**, ja **pura** paketti (älä aja suoraan ZIP-tiedoston sisältä).
2. Kaksoisnapsauta **`START-HERE.bat`** ja hyväksy järjestelmänvalvojan oikeudet. Jos näet "Windows suojasi tietokonettasi": **Lisätietoja > Suorita silti**.
3. Valitse ensin **Preview** (4, 5 tai 6) nähdäksesi, mitä muuttuu. Esikatselu ei muuta mitään.
4. Valitse profiili (1, 2 tai 3) ja odota 1-3 minuuttia.
5. **Käynnistä kone uudelleen**, jotta kaikki muutokset tulevat voimaan.

Voit myös ajaa kansioiden `gaming-highend`, `laptop-balanced` ja `low-spec` skriptit suoraan.

---

## Mitä jokaisella ajokerralla tapahtuu

1. Luodaan **palautuspiste** ja **tarkistetaan**, että se syntyi. Jos se epäonnistuu, skripti kysyy ennen jatkamista.
2. Ennen ensimmäistä muutosta alkuperäinen arvo tallennetaan tiedostoon `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Kaikki kirjoitetaan myös lokiin kansioon `C:\ProgramData\WinDebloatToolkit\logs\`.

Skriptin voi ajaa turvallisesti useita kertoja: varmuuskopion alkuperäisiä arvoja ei koskaan korvata.

---

## Näin perut muutokset

- **Revert** (valikko 7, 8 tai 9 tai `Revert-<profiili>.bat`): palauttaa täsmälleen aiemmat arvosi varmuuskopiosta.
- **Järjestelmän palauttaminen**: Win + R, kirjoita `rstrui`, Enter, valitse palautuspiste `WinDebloatToolkit before ...`.
- Revert ei voi asentaa **poistettuja sovelluksia** uudelleen. Revert näyttää listan; asenna haluamasi uudelleen Microsoft Storesta (tai käytä järjestelmän palauttamista).

---

## Lisäasetukset

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: näyttää vain, mitä muuttuisi
- `-Skip network.nagle`: ohittaa verkkosäädön
- `-Skip input`: jättää hiiren kiihdytyksen ennalleen

---

## Tärkeää tietää

- **Visuaaliset tehosteet** eivät nosta pelien FPS:ää; ne vain tekevät työpöydästä nopeamman tuntuisen. Fontit pysyvät pehmeinä (ClearType).
- **SysMain/Superfetch** poistetaan käytöstä vain Low-spec-profiilissa. SSD-levyllä siitä ei ole hyötyä.
- **Low-spec poistaa Xbox-komponentit**: Game Bar ja Xbox-kirjautuminen joissakin Game Pass -peleissä (Forza ym.) lakkaavat toimimasta. Jos käytät niitä, valitse Laptop tai aja `-Skip apps.bloatware`.
- **Verkkosäätö (Nagle)** koskee vain fyysisiä sovittimia (Ethernet/Wi-Fi), ei koskaan Dockeria/WSL:ää/VPN:ää.
- **Horrostila** poistetaan käytöstä vain pöytäkoneissa (kannettavissa ohitetaan automaattisesti).
- Sen jälkeen Edge ja Asetukset voivat näyttää "Organisaatiosi hallitsee joitakin asetuksia". Tämä on normaalia ja häviää Revertin jälkeen.
- Ei koskaan muuteta: Windows Update, Defender, palomuuri, ajurit, Microsoft Store.
