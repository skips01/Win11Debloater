# Laptop (balanced)

For any laptop, including gaming laptops. Cleans up Windows and background activity, but leaves power, battery, heat and GPU settings exactly as they are.

## Is this profile for you?

- Any laptop, whatever its specs: battery-powered machines need Windows' power and heat management left alone
- Also the safest choice for a desktop that fits neither Gaming nor Low-spec (for example 8 GB of RAM on an SSD)
- Very old laptop (8 GB RAM or less, HDD)? [Low-spec](../low-spec) frees more resources and still keeps your power plan

## Files

- `Optimize-Laptop.bat` - asks for admin rights, creates and verifies a restore point, backs up every value it changes, then applies the Laptop profile
- `Revert-Laptop.bat` - restores your exact previous values from the backup (or Windows defaults if there is no backup) and re-enables services and tasks

## What the Laptop profile does

- Removes bloatware apps (Candy Crush, Bing apps, Clipchamp, Cortana, Teams personal...). The Xbox app and Game Bar stay installed.
- Turns off telemetry (DiagTrack service, policy, 7 scheduled tasks), activity history, advertising ID, Recall and the Copilot sidebar
- Removes ads and suggestions in Start, Settings, File Explorer and the lock screen, Bing results in Start search and Widgets
- Stops OneDrive and Edge from starting with Windows or running in the background
- Stops Store apps from running in the background (also saves battery)
- Turns off Game Bar background recording
- Windows Update downloads only from Microsoft, no uploading to other PCs
- Lighter visual effects, faster menus, shows file extensions, cleans temp files

## What it does NOT touch

- Power plan, power throttling, hibernation, sleep
- GPU scheduling, mouse settings, network adapters

## Options

- `Optimize-Laptop.bat -DryRun` - shows the changes without applying them
- `Optimize-Laptop.bat -Skip apps.bloatware` - keeps all preinstalled apps

Full list with every change id: [docs/TWEAKS.md](../docs/TWEAKS.md)
