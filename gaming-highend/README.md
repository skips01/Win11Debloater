# Gaming (high-end desktop)

For desktop gaming PCs. Goal: lower input/network latency and smoother frametimes.

## Is this profile for you?

Use it if your PC is a **desktop** and has most of these:
- CPU with 6+ cores (Intel Core i5 8th gen / AMD Ryzen 5 2000 or newer)
- 16 GB of RAM or more
- Windows on an SSD
- Dedicated GPU (NVIDIA GTX 1060 / RTX, AMD RX 5000 or newer)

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
