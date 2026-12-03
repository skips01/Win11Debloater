# Engine

## Files

- `WinOptimize.ps1` - the PowerShell script that every `.bat` file in this repo calls

## What's inside

- **Tweak catalog**: all 81 changes in one list, each tagged with the profiles that use it (Gaming, Laptop, LowSpec) and its Windows default
- **Restore point**: creates one before every run and checks it really exists; asks before continuing if it doesn't
- **Backup**: saves each original value to `C:\ProgramData\WinDebloatToolkit\backup.json` before the first change, and never overwrites it on later runs
- **Revert**: puts back the exact values from the backup (registry values, service start types, scheduled tasks, power plan, hibernation)
- **Safety checks**: admin check, laptop/battery detection, physical-adapter-only network tweak, Windows version warning
- **Logging**: every run is saved to `C:\ProgramData\WinDebloatToolkit\logs\`

## Advanced usage

You don't need to run it directly, but you can from an admin PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\WinOptimize.ps1 -Preset Gaming -Action List
powershell -ExecutionPolicy Bypass -File .\WinOptimize.ps1 -Preset Laptop -Action Apply -DryRun
powershell -ExecutionPolicy Bypass -File .\WinOptimize.ps1 -Preset LowSpec -Action Revert
```

- `-Preset`: `Gaming`, `Laptop` or `LowSpec`
- `-Action`: `Apply`, `Revert` or `List`
- `-DryRun`: show what would change
- `-Skip <ids>`: leave out changes or whole groups, e.g. `-Skip input,network.nagle`
- `-Force`: don't ask questions
- `-LoadOnly`: used by the tests in [`tests/`](../tests); loads the catalog and stops without touching the PC
