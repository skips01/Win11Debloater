# User guide (English)

Debloat and optimization scripts for Windows 11, with 3 profiles:

| Profile | For |
|---|---|
| **Gaming** | Desktop gaming PC with an SSD (e.g. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Any laptop. Power plan, battery and temperatures are left alone |
| **Low-spec** | Old or weak PCs (4-8 GB RAM, HDD) |

Full list of changes: [TWEAKS.md](../TWEAKS.md)

---

## Before you run it (once)

1. Press Win, type "Create a restore point" and open it.
2. In the "System Protection" tab, drive C: should show "On".
3. If it shows "Off": select C: > Configure... > "Turn on system protection" > Apply > OK.

The script tries to turn it on by itself, but it is worth checking.

---

## How to run it

1. On GitHub: green **Code** button > **Download ZIP**, then **extract** the archive (don't run it from inside the ZIP).
2. Double-click **`START-HERE.bat`** and accept the administrator prompt. If you see "Windows protected your PC": **More info > Run anyway**.
3. Choose **Preview** first (4, 5 or 6) to see what will change. Preview changes nothing.
4. Choose your profile (1, 2 or 3) and wait 1-3 minutes.
5. **Restart the PC** so every change takes effect.

You can also run the scripts in the `gaming-highend`, `laptop-balanced` and `low-spec` folders directly.

---

## What happens on every run

1. A **restore point** is created and **checked**. If that fails, the script asks before continuing.
2. Before the first change, the original value is saved to `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Everything is also written to a log in `C:\ProgramData\WinDebloatToolkit\logs\`.

It is safe to run more than once: the original values in the backup are never overwritten.

---

## How to undo

- **Revert** (menu 7, 8 or 9, or `Revert-<profile>.bat`): puts back your exact previous values from the backup.
- **System Restore**: Win + R, type `rstrui`, Enter, pick the `WinDebloatToolkit before ...` restore point.
- **Removed apps** cannot be reinstalled by Revert. Revert prints the list; reinstall the ones you want from the Microsoft Store (or use System Restore).

---

## Advanced options

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: only shows what would change
- `-Skip network.nagle`: skips the network tweak
- `-Skip input`: leaves mouse acceleration as it is

---

## Important notes

- **Visual effects** don't raise FPS in games; they only make the desktop feel faster. Fonts stay smooth (ClearType).
- **SysMain/Superfetch** is only turned off on Low-spec. On an SSD, turning it off brings no benefit.
- **Low-spec removes the Xbox components**: Game Bar and Xbox sign-in in some Game Pass games (Forza etc.) stop working. If you use them, choose Laptop or run with `-Skip apps.bloatware`.
- **The network tweak (Nagle)** is only applied to physical adapters (Ethernet/Wi-Fi), never to Docker/WSL/VPN.
- **Hibernation** is only turned off on desktops (skipped automatically on laptops).
- Afterwards, Edge and Settings may show "Some settings are managed by your organization". This is normal and goes away after Revert.
- Never touched: Windows Update, Defender, firewall, drivers, Microsoft Store.
