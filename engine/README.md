# Engine

- `WinOptimize.ps1` - the PowerShell script every `.bat` file calls. Contains all 75 tweaks for the three profiles, the backup/revert logic, restore point check and logging.

You don't need to run it directly. Advanced usage:

```powershell
powershell -ExecutionPolicy Bypass -File .\WinOptimize.ps1 -Preset Gaming -Action List
```
