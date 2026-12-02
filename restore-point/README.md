# Restore point

## Files

- `Create-RestorePoint.bat` - creates a Windows restore point on its own, without changing anything else

## What it does

- Asks for admin rights
- Turns on System Protection for the system drive if it is off
- Removes the "one restore point per 24 hours" limit, so it always works
- Creates a restore point named `Manual restore point <date> <time>`
- Shows the 3 newest restore points so you can confirm it was created

## Rolling back

Press `Win + R`, type `rstrui`, press Enter and pick the restore point. This undoes everything since that point, including removed apps.

The Optimize and Revert scripts already create a restore point automatically; use this one before any other risky change.
