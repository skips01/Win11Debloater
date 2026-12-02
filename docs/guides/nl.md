# Handleiding (Nederlands)

> Deze handleiding is met AI vertaald. Bij twijfel geldt de [Engelse README](../../README.md). Verbeteringen zijn welkom.

Debloat- en optimalisatiescripts voor Windows 11, met 3 profielen:

| Profiel | Voor |
|---|---|
| **Gaming** | Gaming-desktop met SSD (bijv. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Elke laptop. Energiebeheer, accu en temperaturen blijven ongemoeid |
| **Low-spec** | Oude of trage pc's (4-8 GB RAM, HDD) |

Volledige lijst met wijzigingen: [TWEAKS.md](../TWEAKS.md)

---

## Voordat je het uitvoert (eenmalig)

1. Druk op Win, typ "Een herstelpunt maken" en open het.
2. Op het tabblad "Systeembeveiliging" moet station C: op "Aan" staan.
3. Staat het op "Uit": selecteer C: > Configureren... > "Systeembeveiliging inschakelen" > Toepassen > OK.

Het script probeert het zelf in te schakelen, maar controleren is verstandig.

---

## Zo voer je het uit

1. Op GitHub: groene knop **Code** > **Download ZIP**, en **pak** het archief **uit** (niet starten vanuit de ZIP).
2. Dubbelklik op **`START-HERE.bat`** en accepteer de beheerdersvraag. Zie je "Uw pc is door Windows beveiligd": **Meer informatie > Toch uitvoeren**.
3. Kies eerst **Preview** (4, 5 of 6) om te zien wat er verandert. De voorvertoning wijzigt niets.
4. Kies je profiel (1, 2 of 3) en wacht 1-3 minuten.
5. **Start de pc opnieuw op** zodat alle wijzigingen actief worden.

Je kunt de scripts in de mappen `gaming-highend`, `laptop-balanced` en `low-spec` ook direct starten.

---

## Wat er bij elke run gebeurt

1. Er wordt een **herstelpunt** gemaakt en **gecontroleerd**. Lukt dat niet, dan vraagt het script eerst of je verder wilt.
2. Vóór de eerste wijziging wordt de oorspronkelijke waarde opgeslagen in `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Alles wordt ook in een logbestand gezet in `C:\ProgramData\WinDebloatToolkit\logs\`.

Meerdere keren uitvoeren is veilig: de oorspronkelijke waarden in de back-up worden nooit overschreven.

---

## Ongedaan maken

- **Revert** (menu 7, 8 of 9, of `Revert-<profiel>.bat`): zet je vorige waarden exact terug uit de back-up.
- **Systeemherstel**: Win + R, typ `rstrui`, Enter, kies het herstelpunt `WinDebloatToolkit before ...`.
- **Verwijderde apps** kan Revert niet opnieuw installeren. Revert toont de lijst; installeer de apps die je wilt opnieuw via de Microsoft Store (of gebruik Systeemherstel).

---

## Geavanceerde opties

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: laat alleen zien wat er zou veranderen
- `-Skip network.nagle`: slaat de netwerkaanpassing over
- `-Skip input`: laat de muisversnelling ongemoeid

---

## Belangrijke opmerkingen

- **Visuele effecten** verhogen de FPS in games niet; het bureaublad voelt alleen sneller aan. Lettertypen blijven vloeiend (ClearType).
- **SysMain/Superfetch** wordt alleen bij Low-spec uitgeschakeld. Op een SSD levert uitschakelen niets op.
- **Low-spec verwijdert de Xbox-onderdelen**: Game Bar en de Xbox-aanmelding in sommige Game Pass-games (Forza enz.) werken dan niet meer. Gebruik je die, kies dan Laptop of start met `-Skip apps.bloatware`.
- **De netwerkaanpassing (Nagle)** geldt alleen voor fysieke adapters (Ethernet/wifi), nooit voor Docker/WSL/VPN.
- **Sluimerstand** wordt alleen op desktops uitgeschakeld (op laptops automatisch overgeslagen).
- Daarna kunnen Edge en Instellingen "Sommige instellingen worden beheerd door uw organisatie" tonen. Dat is normaal en verdwijnt na Revert.
- Nooit aangeraakt: Windows Update, Defender, firewall, stuurprogramma's, Microsoft Store.
