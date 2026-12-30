# Windows Debloat Toolkit

Windows debloat and optimization scripts for **gaming PCs, laptops and low-spec PCs**, with a restore point before every run and a one-click **Revert** that puts back your exact original settings. Removed apps are the one exception: Revert lists them, and you reinstall the ones you want from the Microsoft Store.

- **3 profiles**: Gaming (high-end desktop), Laptop (balanced), Low-spec
- **81 changes**: bloatware, telemetry, ads, AI features, background apps, startup items, services, scheduled tasks, gaming and input latency, power, visual effects
- **Safe by design**: restore point first, a backup of every value it changes, a preview mode, and nothing that touches Windows Update, Defender, drivers or the firewall
- **Not a customizer**: no taskbar, Start menu or theme tweaks, and the only File Explorer change is showing file extensions. Only performance and debloat
- **One click**: double-click a `.bat` file, accept the admin prompt, done
- **Step-by-step guide in 25 languages** (see below)

**🌍 Guides:** [English](docs/guides/en.md) · [Română](docs/guides/ro.md) · [Español](docs/guides/es.md) · [Português](docs/guides/pt.md) · [Français](docs/guides/fr.md) · [Deutsch](docs/guides/de.md) · [Italiano](docs/guides/it.md) · [Nederlands](docs/guides/nl.md) · [Svenska](docs/guides/sv.md) · [Suomi](docs/guides/fi.md) · [Polski](docs/guides/pl.md) · [Čeština](docs/guides/cs.md) · [Magyar](docs/guides/hu.md) · [Русский](docs/guides/ru.md) · [Українська](docs/guides/uk.md) · [Türkçe](docs/guides/tr.md) · [العربية](docs/guides/ar.md) · [हिन्दी](docs/guides/hi.md) · [Bahasa Indonesia](docs/guides/id.md) · [Tagalog](docs/guides/tl.md) · [Tiếng Việt](docs/guides/vi.md) · [简体中文](docs/guides/zh-CN.md) · [繁體中文](docs/guides/zh-TW.md) · [日本語](docs/guides/ja.md) · [한국어](docs/guides/ko.md)

> Made for Windows 11. Most changes also work on Windows 10, but it is not tested there.

---

## What it looks like

Everything runs from one menu, `START-HERE.bat`:

```text
============================================================
                WINDOWS DEBLOAT TOOLKIT
============================================================

  OPTIMIZE
    1. Gaming    - desktop, at least: 6 cores (i5-8400 / R5 2600), 16 GB, SSD, GTX 1060
    2. Laptop    - any laptop (keeps battery and heat settings)
    3. Low-spec  - old or weak PC: 8 GB RAM or less, HDD, 4 cores or less

  PREVIEW (shows the list of changes, changes nothing)
    4. Preview Gaming      5. Preview Laptop      6. Preview Low-spec

  UNDO
    7. Revert Gaming       8. Revert Laptop       9. Revert Low-spec

    R. Create a restore point only
    Q. Quit

Choose an option:
```

Options 4 to 6 list every change in a profile and change nothing, so you can read the whole list before you decide.

---

## Quick start

1. **Download**: get the zip from [Releases](../../releases/latest) (or click the green **Code** button > **Download ZIP**), then extract it anywhere (for example to your Desktop). Optional: [verify the download](#verify-your-download).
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
| **Gaming** | Desktop gaming PC with at least a 6-core CPU (i5-8400 / Ryzen 5 2600), 16 GB RAM, an SSD and a GTX 1060-class GPU, up to the newest hardware. Goal: lower latency and smoother frametimes. | [`gaming-highend/`](gaming-highend) |
| **Laptop** | Any laptop, including gaming laptops. Cleans up Windows but leaves power, battery and heat settings alone. | [`laptop-balanced/`](laptop-balanced) |
| **Low-spec** | Old or weak PCs: 8 GB RAM or less, a hard drive, a 4-core or older CPU, or integrated graphics only. Goal: free RAM, CPU and disk activity. | [`low-spec/`](low-spec) |

### What counts as high-end, laptop or low-spec?

#### Gaming (high-end desktop)

A **desktop** (not a laptop) that meets **at least the minimum** column. Anything newer or stronger fits too, up to the latest hardware.

| | Minimum (at least) | Typical to top-end |
|---|---|---|
| **CPU** | 6 cores: Intel Core i5-8400 / AMD Ryzen 5 2600 | i5-12400F, i5-13600K, i7-14700K, Core Ultra 5 245K / 7 265K, Ryzen 5 5600X / 7600, Ryzen 7 5800X3D / 7800X3D / 9800X3D, Ryzen 9 |
| **RAM** | 16 GB, dual-channel (2 sticks) | 32 GB DDR4-3200 or DDR5-6000, or more |
| **GPU** | Dedicated card: NVIDIA GTX 1060 6 GB / GTX 1660, AMD RX 5600 XT | RTX 3060 Ti / 3070 / 4060 Ti / 4070 / 5070 and up, RX 6700 XT / 7800 XT / 9070 and up, Intel Arc B580 |
| **Storage** | Windows on an SSD (SATA is fine) | NVMe SSD |
| **Windows** | Windows 11 (Windows 10 works but isn't tested) | Windows 11 24H2 or newer |

#### Laptop (balanced)

**Any laptop**, whatever its specs:

| Type | Examples |
|---|---|
| Thin and light / office | Intel Core i5-1235U / Core Ultra 5 125U, AMD Ryzen 5 5625U / 7 7730U, integrated graphics |
| Gaming laptop | Core i7-13650HX / Ryzen 7 7840HS with RTX 4050 / 4060 / 4070 / 5070 Laptop GPU |
| Older laptop on an SSD with 16 GB RAM | Core i5-8250U / Ryzen 5 3500U |

Laptops run on battery and have tight cooling, so they need Windows' power and heat management left alone. That's why even a strong gaming laptop should use **Laptop**, not Gaming.

#### Low-spec (old or weak PC)

A desktop or laptop with **any one** of these:

| | Low-spec if... | Examples |
|---|---|---|
| **RAM** | 8 GB or less | 4 GB or 8 GB, especially a single stick |
| **Storage** | Windows on a hard drive (HDD) | Any 5400/7200 rpm drive, eMMC |
| **CPU** | 4 cores or fewer, or older than ~2017 | Core i3-7100, i5-4460 / 6500, Pentium G4560, Celeron N4020, AMD FX-6300, Athlon 3000G, Ryzen 3 1200 |
| **GPU** | Integrated graphics only | Intel HD 4600 / UHD 620, AMD Radeon Vega 3 / 8 |

On a laptop it still keeps your power plan, so it's safe for old laptops too.

#### In between?

- Example: 4-core i5-7500 desktop with 16 GB RAM, an SSD and a GTX 1050. That's too weak for Gaming but not low-spec, so use **Laptop**. It's the safest profile and makes no power or hardware changes.
- Check your specs: press `Ctrl + Shift + Esc` to open Task Manager, then go to **Performance**:
  - **CPU** shows the model and number of cores
  - **Memory** shows the amount of RAM and how many slots are used
  - **Disk 0** shows SSD or HDD
  - **GPU** shows your graphics card
- Not sure? Run the **Preview** first. You can always **Revert**.

### What each profile does

| | Gaming | Laptop | Low-spec |
|---|:-:|:-:|:-:|
| Remove bloatware apps (Candy Crush, Bing apps, Clipchamp, Cortana...) | ✅ | ✅ | ✅ |
| Remove Xbox app and overlay | — | — | ✅ |
| Telemetry off (service, policy, 7 scheduled tasks) | ✅ | ✅ | ✅ |
| Ads, tips, suggestions, Bing in Start search, Widgets off | ✅ | ✅ | ✅ |
| Activity history, advertising ID off | ✅ | ✅ | ✅ |
| AI off: Recall, Click to Do, Copilot app, AI in Notepad, Paint, Edge and Chrome | ✅ | ✅ | ✅ |
| Windows AI service (WSAIFabricSvc) starts only when needed | ✅ | ✅ | ✅ |
| Chrome's ~4 GB on-device AI model is not downloaded | ✅ | ✅ | ✅ |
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

## How is this different from Win11Debloat?

[Raphire's Win11Debloat](https://github.com/Raphire/Win11Debloat) is the well-known tool in this area. It is far more widely used, and it also has a preview, a registry backup and a restore point option. The two overlap a lot on bloatware, telemetry, ads and AI features. The difference is the approach:

| If you want... | Use |
|---|---|
| To pick changes one by one, or to customize the taskbar, Start menu, File Explorer or Windows Update | Win11Debloat |
| One choice based on your hardware (gaming desktop, laptop or low-spec PC), including services, power and scheduling changes that fit it | This toolkit |

The projects are not related. Pick one rather than running both: if you do run both, each tool's backup only knows the values it found when it ran.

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
├── tests/
│   └── WinOptimize.Tests.ps1      Pester tests for the catalog and backup/revert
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

## Verify your download

Every release lists the SHA-256 hash of its zip in the release notes. To check that your copy is the real, unmodified file, open PowerShell in the folder you downloaded it to and run:

```powershell
Get-FileHash .\windows-debloat-toolkit-v2.1.0.zip -Algorithm SHA256
```

The `Hash` it prints must match the one in the release notes exactly. If it doesn't, delete the file and download it again from this repository's Releases page.

## Tests

The tweak catalog and the backup/revert logic are covered by [Pester](https://pester.dev) tests in [`tests/`](tests), which run on Windows on every push. They check that every change has a unique id, a revert path and a row in [docs/TWEAKS.md](docs/TWEAKS.md), and they do a real apply, backup and revert round trip on a throwaway registry key. To run them yourself:

```powershell
Install-Module Pester -MinimumVersion 5.5.0 -Scope CurrentUser
Invoke-Pester -Path tests
```

## What this toolkit deliberately does NOT touch

- **Windows Update** (only the peer-to-peer upload part of Delivery Optimization is turned off; updates download normally)
- **Microsoft Defender**, SmartScreen, the firewall, UAC
- **Drivers**, network adapters' power settings, BIOS
- **Microsoft Store**, Edge itself, the Xbox app (except on Low-spec), Teams for work
- **OEM apps that control hardware** (HP Power Manager, OMEN Command Center, Lenovo Vantage, Dell SupportAssist, MyASUS...). Only OEM welcome, registration and promo apps are removed
- **UI customization**: taskbar, Start menu, File Explorer, context menu, themes
- **Printing**, Bluetooth, location, Windows Hello
- **Pagefile**, core parking hacks, timer resolution hacks and other "registry magic" that has no measurable benefit on modern Windows

## Warnings, read before running

- **Run it on your own PC.** Don't run it on a work or school PC managed by an IT department.
- **"Managed by your organization".** Some changes are written as policies (Edge, Chrome, Widgets, telemetry, AI). Windows and Edge then show a note like *"Some settings are managed by your organization"*. This is normal; Revert removes the note.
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
| "Windows protects this setting on this PC" | Some newer Windows builds lock a few policy keys (for example Widgets) so that even administrators can't change them. The toolkit leaves that setting alone and carries on; nothing is broken. |
| "Could not create a restore point" | Open *Create a restore point* from Start, select `C:` > **Configure** > **Turn on system protection**, then run again. |
| Something feels off after a run | Run the matching Revert, restart. Still off? Use System Restore. |
| Want to see what happened | Open the latest log in `C:\ProgramData\WinDebloatToolkit\logs\`. |

---

## Changelog

**v2.1**
- Added: more AI features off in every profile: Click to Do, AI in Notepad and Paint, Copilot and AI in Edge, Gemini and AI in Chrome (including the ~4 GB on-device model download). The Windows AI service (WSAIFabricSvc) now starts only when needed.
- Added: Windows App (Windows 365) and OEM welcome/registration/promo apps (HP, Acer, Dell, Samsung) to the bloatware list. OEM apps that control hardware are kept.
- Changed: `ai.copilot` is now labelled as the legacy Copilot sidebar policy. On Windows 11 24H2 and later, Copilot is a Store app and removing it in `apps.bloatware` is what turns it off.
- Added: Pester tests and a GitHub workflow that runs them on Windows PowerShell 5.1 and PowerShell 7.
- Added: SHA-256 hash of the release zip in the release notes, and how to check it.
- Every new change is backed up and reverted like the rest.
- Changed: a setting that Windows itself locks (access denied even for administrators, seen with Widgets on newer builds) is now reported as "locked by Windows, left unchanged" instead of as a failed change.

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
