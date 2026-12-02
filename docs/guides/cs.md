# Návod k použití (Čeština)

> Tento návod byl přeložen pomocí AI. V případě nejasností platí [anglické README](../../README.md). Opravy jsou vítány.

Skripty pro odlehčení (debloat) a optimalizaci Windows 11 se 3 profily:

| Profil | Pro koho |
|---|---|
| **Gaming** | Herní stolní PC s SSD (např. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Jakýkoli notebook. Schéma napájení, baterie a teploty zůstávají beze změny |
| **Low-spec** | Starší nebo slabší počítače (4-8 GB RAM, HDD) |

Úplný seznam změn: [TWEAKS.md](../TWEAKS.md)

---

## Před spuštěním (jednou)

1. Stiskněte Win, napište „Vytvořit bod obnovení“ a otevřete.
2. Na kartě „Ochrana systému“ musí mít disk C: stav „Zapnuto“.
3. Pokud je „Vypnuto“: vyberte C: > Konfigurovat... > „Zapnout ochranu systému“ > Použít > OK.

Skript se ji pokusí zapnout sám, ale je dobré to zkontrolovat.

---

## Jak spustit

1. Na GitHubu: zelené tlačítko **Code** > **Download ZIP** a archiv **rozbalte** (nespouštějte přímo ze ZIPu).
2. Dvakrát klikněte na **`START-HERE.bat`** a potvrďte žádost o oprávnění správce. Pokud se zobrazí „Systém Windows ochránil váš počítač“: **Další informace > Přesto spustit**.
3. Nejprve zvolte **Preview** (4, 5 nebo 6) a podívejte se, co se změní. Náhled nic nemění.
4. Zvolte svůj profil (1, 2 nebo 3) a počkejte 1-3 minuty.
5. **Restartujte počítač**, aby se všechny změny projevily.

Skripty ve složkách `gaming-highend`, `laptop-balanced` a `low-spec` můžete spouštět i přímo.

---

## Co se děje při každém spuštění

1. Vytvoří se **bod obnovení** a **ověří** se, že vznikl. Pokud se to nepodaří, skript se před pokračováním zeptá.
2. Před první změnou se původní hodnota uloží do `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Vše se také zapisuje do logu v `C:\ProgramData\WinDebloatToolkit\logs\`.

Spouštět opakovaně je bezpečné: původní hodnoty v záloze se nikdy nepřepíšou.

---

## Jak vrátit změny

- **Revert** (nabídka 7, 8 nebo 9, nebo `Revert-<profil>.bat`): vrátí přesně vaše předchozí hodnoty ze zálohy.
- **Obnovení systému**: Win + R, napište `rstrui`, Enter, vyberte bod `WinDebloatToolkit before ...`.
- **Odstraněné aplikace** Revert znovu nenainstaluje. Revert vypíše jejich seznam; ty, které chcete, nainstalujte znovu z Microsoft Store (nebo použijte Obnovení systému).

---

## Pokročilé možnosti

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: pouze ukáže, co by se změnilo
- `-Skip network.nagle`: přeskočí úpravu sítě
- `-Skip input`: ponechá akceleraci myši beze změny

---

## Důležité poznámky

- **Vizuální efekty** nezvyšují FPS ve hrách; plocha jen působí svižněji. Písma zůstávají vyhlazená (ClearType).
- **SysMain/Superfetch** se vypíná jen v profilu Low-spec. Na SSD jeho vypnutí nic nepřinese.
- **Low-spec odstraní komponenty Xbox**: Game Bar a přihlášení Xbox v některých hrách z Game Passu (Forza apod.) přestanou fungovat. Pokud je používáte, zvolte Laptop nebo spusťte s `-Skip apps.bloatware`.
- **Úprava sítě (Nagle)** se týká jen fyzických adaptérů (Ethernet/Wi-Fi), nikdy Dockeru/WSL/VPN.
- **Režim hibernace** se vypíná jen na stolních počítačích (na noteboocích se automaticky přeskočí).
- Poté mohou Edge a Nastavení zobrazovat „Některá nastavení spravuje vaše organizace“. Je to normální a po Revert to zmizí.
- Nikdy se nemění: Windows Update, Defender, firewall, ovladače, Microsoft Store.
