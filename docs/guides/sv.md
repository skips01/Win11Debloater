# Användarguide (Svenska)

> Den här guiden är översatt med AI. Vid oklarheter gäller [den engelska README-filen](../../README.md). Rättelser välkomnas.

Skript för debloat och optimering av Windows 11, med 3 profiler:

| Profil | För |
|---|---|
| **Gaming** | Stationär speldator med SSD (t.ex. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Alla bärbara datorer. Energischema, batteri och temperaturer lämnas orörda |
| **Low-spec** | Gamla eller svaga datorer (4-8 GB RAM, HDD) |

Fullständig lista över ändringar: [TWEAKS.md](../TWEAKS.md)

---

## Innan du kör (en gång)

1. Tryck på Win, skriv "Skapa en återställningspunkt" och öppna den.
2. På fliken "Systemskydd" ska enhet C: visa "På".
3. Om det står "Av": markera C: > Konfigurera... > "Aktivera systemskydd" > Verkställ > OK.

Skriptet försöker aktivera det själv, men det är bra att kontrollera.

---

## Så kör du det

1. På GitHub: grön knapp **Code** > **Download ZIP**, och **packa upp** arkivet (kör inte inifrån ZIP-filen).
2. Dubbelklicka på **`START-HERE.bat`** och godkänn administratörsfrågan. Om "Windows skyddade datorn" visas: **Mer information > Kör ändå**.
3. Välj **Preview** först (4, 5 eller 6) för att se vad som ändras. Förhandsvisningen ändrar ingenting.
4. Välj din profil (1, 2 eller 3) och vänta 1-3 minuter.
5. **Starta om datorn** så att alla ändringar börjar gälla.

Du kan också köra skripten i mapparna `gaming-highend`, `laptop-balanced` och `low-spec` direkt.

---

## Vad som händer vid varje körning

1. En **återställningspunkt** skapas och **kontrolleras**. Om det misslyckas frågar skriptet innan det fortsätter.
2. Före den första ändringen sparas originalvärdet i `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Allt skrivs också till en logg i `C:\ProgramData\WinDebloatToolkit\logs\`.

Det är säkert att köra flera gånger: originalvärdena i säkerhetskopian skrivs aldrig över.

---

## Så ångrar du

- **Revert** (meny 7, 8 eller 9, eller `Revert-<profil>.bat`): återställer exakt dina tidigare värden från säkerhetskopian.
- **Systemåterställning**: Win + R, skriv `rstrui`, Enter, välj punkten `WinDebloatToolkit before ...`.
- **Borttagna appar** kan Revert inte installera om. Revert visar listan; installera om de du vill ha från Microsoft Store (eller använd Systemåterställning).

---

## Avancerade alternativ

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: visar bara vad som skulle ändras
- `-Skip network.nagle`: hoppar över nätverksjusteringen
- `-Skip input`: lämnar musacceleration som den är

---

## Viktigt att veta

- **Visuella effekter** höjer inte FPS i spel; skrivbordet känns bara snabbare. Teckensnitten förblir utjämnade (ClearType).
- **SysMain/Superfetch** stängs bara av i Low-spec. På en SSD ger det ingen fördel att stänga av den.
- **Low-spec tar bort Xbox-komponenterna**: Game Bar och Xbox-inloggning i vissa Game Pass-spel (Forza m.fl.) slutar fungera. Använder du dem, välj Laptop eller kör med `-Skip apps.bloatware`.
- **Nätverksjusteringen (Nagle)** gäller bara fysiska adaptrar (Ethernet/Wi-Fi), aldrig Docker/WSL/VPN.
- **Viloläge (hibernation)** stängs bara av på stationära datorer (hoppas över automatiskt på bärbara).
- Efteråt kan Edge och Inställningar visa "Vissa inställningar hanteras av din organisation". Det är normalt och försvinner efter Revert.
- Rörs aldrig: Windows Update, Defender, brandvägg, drivrutiner, Microsoft Store.
