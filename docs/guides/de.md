# Anleitung (Deutsch)

> Diese Anleitung wurde mit KI übersetzt. Bei Unklarheiten gilt die [englische README](../../README.md). Korrekturen sind willkommen.

Debloat- und Optimierungsskripte für Windows 11 mit 3 Profilen:

| Profil | Für |
|---|---|
| **Gaming** | Gaming-Desktop-PC mit SSD (z. B. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Jeder Laptop. Energieplan, Akku und Temperaturen bleiben unverändert |
| **Low-spec** | Alte oder schwache PCs (4-8 GB RAM, HDD) |

Vollständige Liste aller Änderungen: [TWEAKS.md](../TWEAKS.md)

---

## Vor dem Ausführen (einmalig)

1. Win-Taste drücken, "Wiederherstellungspunkt erstellen" eingeben und öffnen.
2. Im Tab "Computerschutz" muss Laufwerk C: auf "Ein" stehen.
3. Steht dort "Aus": C: auswählen > Konfigurieren... > "Computerschutz aktivieren" > Übernehmen > OK.

Das Skript versucht, ihn selbst zu aktivieren, aber eine Kontrolle schadet nicht.

---

## So führst du es aus

1. Auf GitHub: grüner Button **Code** > **Download ZIP**, dann das Archiv **entpacken** (nicht direkt aus dem ZIP starten).
2. **`START-HERE.bat`** doppelklicken und die Administrator-Abfrage bestätigen. Erscheint "Der Computer wurde durch Windows geschützt": **Weitere Informationen > Trotzdem ausführen**.
3. Zuerst **Preview** (4, 5 oder 6) wählen, um zu sehen, was sich ändert. Die Vorschau ändert nichts.
4. Dein Profil (1, 2 oder 3) wählen und 1-3 Minuten warten.
5. **PC neu starten**, damit alle Änderungen wirksam werden.

Du kannst die Skripte in den Ordnern `gaming-highend`, `laptop-balanced` und `low-spec` auch direkt starten.

---

## Was bei jedem Durchlauf passiert

1. Ein **Wiederherstellungspunkt** wird erstellt und **überprüft**. Schlägt das fehl, fragt das Skript, bevor es weitermacht.
2. Vor der ersten Änderung wird der Originalwert in `C:\ProgramData\WinDebloatToolkit\backup.json` gesichert.
3. Alles wird zusätzlich in ein Log unter `C:\ProgramData\WinDebloatToolkit\logs\` geschrieben.

Mehrfaches Ausführen ist sicher: Die Originalwerte im Backup werden nie überschrieben.

---

## Rückgängig machen

- **Revert** (Menü 7, 8 oder 9 oder `Revert-<Profil>.bat`): stellt deine vorherigen Werte exakt aus dem Backup wieder her.
- **Systemwiederherstellung**: Win + R, `rstrui` eingeben, Enter, den Punkt `WinDebloatToolkit before ...` wählen.
- **Entfernte Apps** kann Revert nicht neu installieren. Revert zeigt die Liste an; installiere die gewünschten Apps aus dem Microsoft Store neu (oder nutze die Systemwiederherstellung).

---

## Erweiterte Optionen

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: zeigt nur an, was sich ändern würde
- `-Skip network.nagle`: überspringt die Netzwerk-Optimierung
- `-Skip input`: lässt die Mausbeschleunigung unverändert

---

## Wichtige Hinweise

- Die **visuellen Effekte** erhöhen die FPS in Spielen nicht; der Desktop fühlt sich nur flotter an. Schriften bleiben geglättet (ClearType).
- **SysMain/Superfetch** wird nur bei Low-spec deaktiviert. Auf einer SSD bringt das Abschalten nichts.
- **Low-spec entfernt die Xbox-Komponenten**: Game Bar und die Xbox-Anmeldung in einigen Game-Pass-Spielen (Forza usw.) funktionieren dann nicht mehr. Wenn du sie nutzt, nimm Laptop oder starte mit `-Skip apps.bloatware`.
- **Die Netzwerk-Optimierung (Nagle)** gilt nur für physische Adapter (Ethernet/WLAN), nie für Docker/WSL/VPN.
- Der **Ruhezustand** wird nur auf Desktop-PCs deaktiviert (auf Laptops automatisch übersprungen).
- Danach zeigen Edge und die Einstellungen eventuell "Einige Einstellungen werden von Ihrer Organisation verwaltet". Das ist normal und verschwindet nach Revert.
- Nie angefasst: Windows Update, Defender, Firewall, Treiber, Microsoft Store.
