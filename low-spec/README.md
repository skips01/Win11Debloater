# Low-spec

For old or weak PCs. Goal: free as much RAM, CPU time and disk activity as possible.

## Is this profile for you?

Use it if your PC (desktop or laptop) has **any one** of these:

| | Low-spec if... | Examples |
|---|---|---|
| **RAM** | 8 GB or less | 4 GB or 8 GB, especially a single stick |
| **Storage** | Windows on a hard drive | 5400/7200 rpm HDD, eMMC |
| **CPU** | 4 cores or fewer, or older than ~2017 | Core i3-7100, i5-4460 / 6500, Pentium G4560, Celeron N4020, FX-6300, Athlon 3000G, Ryzen 3 1200 |
| **GPU** | Integrated graphics only | Intel HD 4600 / UHD 620, AMD Vega 3 / 8 |

Works on old laptops too: the power plan is left alone when a battery is detected.

## Files

- `Optimize-LowSpec.bat` - asks for admin rights, creates and verifies a restore point, backs up every value it changes, then applies the Low-spec profile
- `Revert-LowSpec.bat` - restores your exact previous values from the backup (or Windows defaults if there is no backup) and re-enables services and tasks

## What the Low-spec profile does

- Removes bloatware apps **including the Xbox app and Xbox overlay components**
- Turns off telemetry (DiagTrack service, policy, 7 scheduled tasks), activity history, advertising ID, Recall and the Copilot sidebar
- Removes ads and suggestions in Start, Settings, File Explorer and the lock screen, Bing results in Start search and Widgets
- Stops OneDrive and Edge from starting with Windows or running in the background, and Store apps from running in the background
- Disables SysMain/Superfetch; Windows Search, Program Compatibility Assistant and Link Tracking only start when needed
- High Performance power plan on desktops (laptops keep their plan)
- Turns off Game Bar background recording and makes sure Game Mode is on
- Lighter visual effects, faster menus, shows file extensions, cleans temp files

## Heads-up

- Without the Xbox components, Game Bar and Xbox sign-in in some Game Pass games (Forza, Sea of Thieves...) stop working. Use `-Skip apps.bloatware` if you need them.
- With Windows Search on demand, the first search after boot is slower.

## Options

- `Optimize-LowSpec.bat -DryRun` - shows the changes without applying them
- `Optimize-LowSpec.bat -Skip apps.bloatware` - keeps all preinstalled apps, Xbox included

Full list with every change id: [docs/TWEAKS.md](../docs/TWEAKS.md)
