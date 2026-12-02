# Windows Debloat Toolkit

Windows debloat and optimization scripts for **gaming PCs, laptops and low-spec PCs**, with a restore point before every run and a one-click **Revert** that puts back your exact original settings.

- **3 profiles**: Gaming (high-end desktop), Laptop (balanced), Low-spec
- **75 changes**: bloatware, telemetry, ads, background apps, startup items, services, scheduled tasks, gaming and input latency, power, visual effects
- **Safe by design**: restore point first, a backup of every value it changes, a preview mode, and nothing that touches Windows Update, Defender, drivers or the firewall
- **One click**: double-click a `.bat` file, accept the admin prompt, done
- **Step-by-step guide in 25 languages** (see below)

**🌍 Guides:** [English](docs/guides/en.md) · [Română](docs/guides/ro.md) · [Español](docs/guides/es.md) · [Português](docs/guides/pt.md) · [Français](docs/guides/fr.md) · [Deutsch](docs/guides/de.md) · [Italiano](docs/guides/it.md) · [Nederlands](docs/guides/nl.md) · [Svenska](docs/guides/sv.md) · [Suomi](docs/guides/fi.md) · [Polski](docs/guides/pl.md) · [Čeština](docs/guides/cs.md) · [Magyar](docs/guides/hu.md) · [Русский](docs/guides/ru.md) · [Українська](docs/guides/uk.md) · [Türkçe](docs/guides/tr.md) · [العربية](docs/guides/ar.md) · [हिन्दी](docs/guides/hi.md) · [Bahasa Indonesia](docs/guides/id.md) · [Tagalog](docs/guides/tl.md) · [Tiếng Việt](docs/guides/vi.md) · [简体中文](docs/guides/zh-CN.md) · [繁體中文](docs/guides/zh-TW.md) · [日本語](docs/guides/ja.md) · [한국어](docs/guides/ko.md)

> Made for Windows 11. Most changes also work on Windows 10, but it is not tested there.

---

## Quick start

1. **Download**: click the green **Code** button > **Download ZIP**, then extract it anywhere (for example to your Desktop).
2. **Open the folder** and double-click **`START-HERE.bat`**. Accept the admin prompt.
   If Windows shows "Windows protected your PC", click **More info > Run anyway**.
3. **Preview first** (options 4 to 6) to see exactly what will change. Nothing is changed in preview mode.
4. **Pick your profile** (options 1 to 3) and let it run. It takes 1 to 3 minutes.
5. **Restart** the PC.

Don't like something? Run the matching **Revert** option (7 to 9) and restart.

You can also skip the menu and run the scripts in each folder directly.

---

## Which profile should I use?

| Profile | For | Folder |
|---|---|---|
| **Gaming** | Desktop gaming PC with a decent CPU/GPU and an SSD (for example i5-12400F + RTX 3060 Ti + 32 GB). Goal: lower latency and smoother frametimes. | [`gaming-highend/`](gaming-highend) |
| **Laptop** | Any laptop, including gaming laptops. Cleans up Windows but leaves power, battery and heat settings alone. | [`laptop-balanced/`](laptop-balanced) |
| **Low-spec** | Old or weak PCs (4 to 8 GB RAM, HDD, older CPU). Goal: free RAM, CPU and disk activity. | [`low-spec/`](low-spec) |

### What counts as high-end, laptop or low-spec?

**Gaming (high-end desktop)** fits if your PC is a **desktop** (not a laptop) and has most of these:
- CPU with 6 or more cores: Intel Core i5 8th gen or newer, or AMD Ryzen 5 2000 series or newer
- 16 GB of RAM or more
- Windows installed on an SSD (SATA or NVMe)
- A dedicated graphics card: NVIDIA GTX 1060 / RTX series, or AMD RX 5000 series or newer

**Laptop (balanced)** fits **any laptop**, cheap or expensive, including gaming laptops:
- It runs on a battery, so it needs Windows' power and heat management to stay as it is
- Choose it even if your laptop has strong specs: the Gaming profile's power changes are meant for desktops

**Low-spec (old or weak PC)** fits if your PC has any of these:
- 8 GB of RAM or less
- Windows installed on a hard drive (HDD) instead of an SSD
- CPU with 4 cores or fewer: Intel Core i3 / Pentium / Celeron, Intel 7th gen or older, AMD Ryzen 1000 / FX / Athlon
- Only integrated graphics (Intel HD/UHD, AMD Vega)
- Low-spec works on old laptops too: it keeps the current power plan when a battery is detected

**Not sure?**
- Check your PC: press `Ctrl + Shift + Esc` to open Task Manager, go to **Performance**, and look at **CPU** (cores), **Memory** (GB) and **Disk** (type: SSD or HDD)
- A desktop that fits neither list (for example 8 GB of RAM on an SSD) works fine with **Laptop**: it's the safest profile
- Run the **Preview** first; you can always **Revert**

### What each profile does

| | Gaming | Laptop | Low-spec |
|---|:-:|:-:|:-:|
| Remove bloatware apps (Candy Crush, Bing apps, Clipchamp, Cortana...) | ✅ | ✅ | ✅ |
| Remove Xbox app and overlay | — | — | ✅ |
| Telemetry off (service, policy, 7 scheduled tasks) | ✅ | ✅ | ✅ |
| Ads, tips, suggestions, Bing in Start search, Widgets off | ✅ | ✅ | ✅ |
| Activity history, advertising ID, Recall, Copilot sidebar off | ✅ | ✅ | ✅ |
| OneDrive and Edge stop auto-starting / running in background | ✅ | ✅ | ✅ |
| Background Store apps off | ✅ | ✅ | ✅ |
| Game Bar background recording off | ✅ | ✅ | ✅ |
| Lighter visual effects, faster menus (text stays smooth) | ✅ | ✅ | ✅ |
| Show file extensions | ✅ | ✅ | ✅ |
| Clean temp files | ✅ | ✅ | ✅ |
| Ultimate Performance power plan | ✅ | — | High Performance (desktops only) |
| Hibernation off (frees disk space equal to your RAM) | ✅ (desktops only) | — | — |
| Power throttling off | ✅ | — | — |
| GPU hardware scheduling (HAGS) on | ✅ | — | — |
| Game scheduling priority, multimedia throttling | ✅ | — | — |
| Mouse acceleration off (1:1 aim) | ✅ | — | — |
| Nagle's algorithm off (physical network adapters only) | ✅ | — | — |
| SysMain off, Search indexer on demand | — | — | ✅ |

The full list, with the id of every single change, is in **[docs/TWEAKS.md](docs/TWEAKS.md)**.

---

## Repository layout

```
windows-debloat-toolkit/
├── START-HERE.bat                 Menu: optimize, preview, revert, restore point
├── gaming-highend/
│   ├── Optimize-Gaming.bat
│   └── Revert-Gaming.bat
├── laptop-balanced/
│   ├── Optimize-Laptop.bat
│   └── Revert-Laptop.bat
├── low-spec/
│   ├── Optimize-LowSpec.bat
│   └── Revert-LowSpec.bat
├── restore-point/
│   └── Create-RestorePoint.bat    Make a restore point by itself
├── engine/
│   └── WinOptimize.ps1            The actual logic (all profiles, one tweak catalog)
└── docs/
    ├── TWEAKS.md                  Every change, per profile
    └── guides/                    Step-by-step guide in 25 languages
```

The `.bat` files are small launchers. All the work happens in `engine/WinOptimize.ps1`, so **keep the folders together**: a `.bat` copied on its own will not find the engine.

---

## Guides in your language

The same step-by-step guide (before you run, how to run, how to undo, important notes) is available in 25 languages. Translations other than English were made with AI; if something reads oddly, the English text is the reference and corrections are welcome as pull requests.

| | | | |
|---|---|---|---|
| [English](docs/guides/en.md) | [Română](docs/guides/ro.md) | [Español](docs/guides/es.md) | [Português](docs/guides/pt.md) |
| [Français](docs/guides/fr.md) | [Deutsch](docs/guides/de.md) | [Italiano](docs/guides/it.md) | [Nederlands](docs/guides/nl.md) |
| [Svenska](docs/guides/sv.md) | [Suomi](docs/guides/fi.md) | [Polski](docs/guides/pl.md) | [Čeština](docs/guides/cs.md) |
| [Magyar](docs/guides/hu.md) | [Русский](docs/guides/ru.md) | [Українська](docs/guides/uk.md) | [Türkçe](docs/guides/tr.md) |
| [العربية](docs/guides/ar.md) | [हिन्दी](docs/guides/hi.md) | [Bahasa Indonesia](docs/guides/id.md) | [Tagalog](docs/guides/tl.md) |
| [Tiếng Việt](docs/guides/vi.md) | [简体中文](docs/guides/zh-CN.md) | [繁體中文](docs/guides/zh-TW.md) | [日本語](docs/guides/ja.md) |
| [한국어](docs/guides/ko.md) | | | |

---

## How the safety net works

Every run goes through the same steps:

1. **Restore point.** System Protection is turned on for `C:` if needed, the 24-hour restore point limit is lifted, and a restore point named `WinDebloatToolkit before Apply <profile>` is created. The script **checks** that it was really created. If it wasn't (System Protection blocked, virtual machine...), it asks before going on.
2. **Backup.** Before a setting is changed for the first time, its current value is saved to
   `C:\ProgramData\WinDebloatToolkit\backup.json`. Running the script again never overwrites your original values.
3. **Log.** Everything shown on screen is also saved to `C:\ProgramData\WinDebloatToolkit\logs\`.

## How to undo

You have three levels of undo, from smallest to biggest:

| Option | What it does |
|---|---|
| **Revert script** (`Revert-<profile>.bat` or menu 7 to 9) | Puts back the exact values from the backup file, re-enables services and tasks, restores your previous power plan and hibernation. If there is no backup (for example you used the old v1 scripts), it falls back to Windows defaults. |
| **Skip a change** | Run again without the change you don't want: `Optimize-Gaming.bat -Skip input` (see the ids in [docs/TWEAKS.md](docs/TWEAKS.md)). |
| **System Restore** | Press `Win + R`, type `rstrui`, press Enter, and pick the `WinDebloatToolkit before ...` restore point. This rolls back everything, including removed apps. |

**Removed apps are the one thing Revert cannot bring back.** The Revert script prints the list of apps that were removed; reinstall the ones you want from the Microsoft Store (or use System Restore).

---

## Advanced usage

All launchers accept extra options:

```bat
:: See what would change, change nothing
gaming-highend\Optimize-Gaming.bat -DryRun

:: Leave out some changes (ids or whole groups from docs/TWEAKS.md)
gaming-highend\Optimize-Gaming.bat -Skip network.nagle,apps.bloatware
gaming-highend\Optimize-Gaming.bat -Skip input

:: No questions (continues even if the restore point fails)
low-spec\Optimize-LowSpec.bat -Force
```

Or call the engine directly from an admin PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\engine\WinOptimize.ps1 -Preset Gaming -Action List
powershell -ExecutionPolicy Bypass -File .\engine\WinOptimize.ps1 -Preset Laptop -Action Apply -DryRun
```

`-Preset` is `Gaming`, `Laptop` or `LowSpec`. `-Action` is `Apply`, `Revert` or `List`.

---

## What this toolkit deliberately does NOT touch

- **Windows Update** (only the peer-to-peer upload part of Delivery Optimization is turned off; updates download normally)
- **Microsoft Defender**, SmartScreen, the firewall, UAC
- **Drivers**, network adapters' power settings, BIOS
- **Microsoft Store**, Edge itself, the Xbox app (except on Low-spec), Teams for work
- **Printing**, Bluetooth, location, Windows Hello
- **Pagefile**, core parking hacks, timer resolution hacks and other "registry magic" that has no measurable benefit on modern Windows

## Warnings, read before running

- **Run it on your own PC.** Don't run it on a work or school PC managed by an IT department.
- **"Managed by your organization".** Some changes are written as policies (Edge, Widgets, telemetry). Windows and Edge then show a note like *"Some settings are managed by your organization"*. This is normal; Revert removes the note.
- **Low-spec removes the Xbox components.** Game Bar and Xbox sign-in inside some Game Pass / Microsoft Store games (Forza, Sea of Thieves...) stop working. If you play those, use the Laptop profile, or run Low-spec with `-Skip apps.bloatware`.
- **Mouse acceleration (Gaming).** Turning off "Enhance pointer precision" is great for aiming but feels slower on the desktop at first. Skip it with `-Skip input`.
- **Nagle's algorithm (Gaming).** Only applied to physical Ethernet/Wi-Fi adapters, never to Docker, WSL, Hyper-V or VPN adapters. The effect is small (most games already use UDP). Skip it with `-Skip network.nagle`.
- **Hibernation (Gaming).** On desktops, hibernation and Fast Startup are turned off. It is skipped automatically when a battery is detected.
- **HAGS (Gaming).** Hardware-accelerated GPU scheduling needs an NVIDIA GTX 10-series / AMD RX 5000 or newer and a current driver. If you see stutter in a specific game, try `Revert` or turn it off in *Settings > Display > Graphics*.
- **Visual effects** make Windows feel snappier but don't raise FPS in games.
- **Admin account.** Run it while signed in as the user you want to optimize. If a different admin account approves the prompt, the per-user settings go to that account instead.
- **No warranty.** These scripts change system settings. You use them at your own risk (see [LICENSE](LICENSE)).

---

## Troubleshooting

| Problem | Fix |
|---|---|
| "Windows protected your PC" | Click **More info > Run anyway**. It shows up for any downloaded `.bat`. |
| Window closes immediately | Keep the whole folder together and extract the ZIP first (don't run it from inside the ZIP). |
| "Could not create a restore point" | Open *Create a restore point* from Start, select `C:` > **Configure** > **Turn on system protection**, then run again. |
| Something feels off after a run | Run the matching Revert, restart. Still off? Use System Restore. |
| Want to see what happened | Open the latest log in `C:\ProgramData\WinDebloatToolkit\logs\`. |

---

## Changelog

**v2.0**
- Rewritten: one PowerShell engine with a single tweak catalog; the `.bat` files are now thin launchers that ask for admin rights by themselves.
- Fixed: the bloatware step of v1 could fail with `'Remove-AppxPackage' is not recognized as an internal or external command`, because cmd split the long PowerShell one-liner at the `|`. App removal now runs inside the PowerShell engine.
- Fixed: running v1 more than once created a new duplicate "Ultimate Performance" plan each time, and the plan lookup only worked on English Windows.
- Fixed: v1 Revert deleted `UserPreferencesMask` and forced HAGS off, which are not the Windows defaults. Revert now restores your real previous values.
- Fixed: v1 disabled OneDrive by blanking its Run entry; it now uses the same switch as Task Manager > Startup.
- Changed: fullscreen optimizations are no longer disabled (on Windows 11 they are needed for Auto HDR and low-latency windowed games). Revert re-enables them if v1 turned them off.
- Changed: the separate "no network tweak" variant is merged into Gaming. The Nagle tweak now only touches physical adapters, so Docker/WSL setups are safe.
- Added: step-by-step guides in 25 languages (`docs/guides/`).
- Added: backup file, preview mode, `-Skip`, log files, restore point verification, laptop detection, 40+ new changes (telemetry tasks, ads, Widgets, Recall, Copilot, Bing search, Edge background, Delivery Optimization, game scheduling, mouse acceleration, hibernation, power throttling...).

**v1.0**: Original batch scripts.

## License

[MIT](LICENSE)
