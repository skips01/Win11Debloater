# Gaming (high-end desktop)

For desktop gaming PCs. Goal: lower input/network latency and smoother frametimes.

## Is this profile for you?

A **desktop** that meets **at least the minimum** column. Anything newer or stronger fits too.

| | Minimum (at least) | Typical to top-end |
|---|---|---|
| **CPU** | 6 cores: i5-8400 / Ryzen 5 2600 | i5-12400F, i5-13600K, Core Ultra 7 265K, Ryzen 5 7600, Ryzen 7 7800X3D / 9800X3D |
| **RAM** | 16 GB dual-channel | 32 GB DDR4-3200 / DDR5-6000 |
| **GPU** | GTX 1060 6 GB / GTX 1660 / RX 5600 XT | RTX 3060 Ti / 4070 / 5070 and up, RX 7800 XT / 9070 and up |
| **Storage** | SATA SSD | NVMe SSD |

On a laptop, use [Laptop](../laptop-balanced) instead. On a weaker desktop, use [Low-spec](../low-spec).

## Files

- `Optimize-Gaming.bat` - asks for admin rights, creates and verifies a restore point, backs up every value it changes, then applies the Gaming profile
- `Revert-Gaming.bat` - restores your exact previous values from the backup (or Windows defaults if there is no backup) and re-enables services and tasks

## What the Gaming profile does

- Removes bloatware apps (Candy Crush, Bing apps, Clipchamp, Cortana, Teams personal...). The Xbox app and Game Bar stay installed.
- Turns off telemetry (DiagTrack service, policy, 7 scheduled tasks), activity history, advertising ID, Recall and the Copilot sidebar
- Removes ads and suggestions in Start, Settings, File Explorer and the lock screen, Bing results in Start search and Widgets
- Stops OneDrive and Edge from starting with Windows or running in the background, and Store apps from running in the background
- Turns off Game Bar background recording and makes sure Game Mode is on
- Enables the Ultimate Performance power plan, turns off power throttling and hibernation (skipped automatically if a battery is detected)
- Turns on hardware-accelerated GPU scheduling (HAGS)
- Raises the CPU/GPU/I/O priority of games and turns off multimedia network throttling
- Turns off mouse acceleration (1:1 aim)
- Turns off Nagle's algorithm on physical Ethernet/Wi-Fi adapters only (Docker, WSL, Hyper-V and VPN are untouched)
- Lighter visual effects, faster menus, no startup delay, shows file extensions, cleans temp files

## Options

- `Optimize-Gaming.bat -DryRun` - shows the changes without applying them
- `Optimize-Gaming.bat -Skip input` - keeps mouse acceleration
- `Optimize-Gaming.bat -Skip network.nagle` - skips the network tweak

Full list with every change id: [docs/TWEAKS.md](../docs/TWEAKS.md)
