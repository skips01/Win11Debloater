# Full list of changes

Generated from the tweak catalog in [`engine/WinOptimize.ps1`](../engine/WinOptimize.ps1). Every row is undone by the matching **Revert** script, except the two marked *one-way*.

Use the **Id** with `-Skip` to leave a change out, for example `Optimize-Gaming.bat -Skip network.nagle,apps.bloatware`. A group name skips the whole group: `-Skip input` leaves out every `input.*` row.

## Safety

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `restore.frequency` | Allow a restore point even if one was made in the last 24h | ✅ | ✅ | ✅ |

## Apps

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `apps.bloatware` | Remove preinstalled bloatware apps, incl. Copilot, Windows App and OEM promo apps (Xbox kept, except on LowSpec) *(one-way: reinstall from the Store)* | ✅ | ✅ | ✅ |

## Startup

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `startup.onedrive` | Stop OneDrive from starting with Windows (same as Task Manager > Startup > Disable; OneDrive is NOT removed) | ✅ | ✅ | ✅ |
| `startup.edge-boost` | Stop Edge preloading at sign-in (Startup Boost) | ✅ | ✅ | ✅ |
| `startup.edge-background` | Stop Edge running in the background after it is closed | ✅ | ✅ | ✅ |
| `startup.delay` | Remove the artificial delay before startup apps launch (SSD systems) | ✅ | — | — |

## Telemetry

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `telemetry.policy` | Set diagnostic data to the minimum allowed | ✅ | ✅ | ✅ |
| `telemetry.diagtrack` | Disable Connected User Experiences and Telemetry service | ✅ | ✅ | ✅ |
| `telemetry.dmwappush` | Disable WAP Push routing service (telemetry helper; not needed on home PCs) | ✅ | ✅ | ✅ |

## Privacy

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `privacy.adid` | Turn off the advertising ID | ✅ | ✅ | ✅ |
| `privacy.tailored` | Turn off "tailored experiences" based on diagnostic data | ✅ | ✅ | ✅ |
| `privacy.feedback-freq` | Never ask for feedback | ✅ | ✅ | ✅ |
| `privacy.feedback-notif` | Hide feedback notifications | ✅ | ✅ | ✅ |
| `privacy.activity-feed` | Turn off activity history (Timeline) | ✅ | ✅ | ✅ |
| `privacy.activity-publish` | Do not record user activities | ✅ | ✅ | ✅ |
| `privacy.activity-upload` | Do not upload user activities | ✅ | ✅ | ✅ |

## AI features

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `ai.recall` | Turn off Recall snapshots (only exists on Copilot+ PCs) | ✅ | ✅ | ✅ |
| `ai.copilot` | Legacy Copilot sidebar policy (older Windows 11 builds; on 24H2+ the Copilot app removal in `apps.bloatware` does the work) | ✅ | ✅ | ✅ |
| `ai.click-to-do` | Turn off Click to Do (screen-reading AI actions, Copilot+ PCs only) | ✅ | ✅ | ✅ |
| `ai.fabric-service` | Windows AI service (WSAIFabricSvc) only starts when needed instead of at every boot | ✅ | ✅ | ✅ |
| `ai.notepad` | Turn off AI in Notepad (Rewrite, Summarize) | ✅ | ✅ | ✅ |
| `ai.paint` | Turn off AI in Paint (Cocreator, Image Creator, Generative fill/erase, background removal) | ✅ | ✅ | ✅ |
| `ai.edge` | Turn off Copilot and AI features in Edge (sidebar, page reading, Compose, on-device AI model). Edge itself is untouched | ✅ | ✅ | ✅ |
| `ai.chrome` | Turn off Gemini and AI features in Chrome, and stop the ~4 GB on-device AI model download (no effect if Chrome is not installed) | ✅ | ✅ | ✅ |

## Telemetry tasks

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `task.compat-appraiser` | Disable "Microsoft Compatibility Appraiser" task (CPU spikes after boot) | ✅ | ✅ | ✅ |
| `task.program-data-updater` | Disable "ProgramDataUpdater" task | ✅ | ✅ | ✅ |
| `task.ceip-consolidator` | Disable CEIP "Consolidator" task | ✅ | ✅ | ✅ |
| `task.ceip-usb` | Disable CEIP "UsbCeip" task | ✅ | ✅ | ✅ |
| `task.disk-diag` | Disable disk diagnostic data collector task | ✅ | ✅ | ✅ |
| `task.feedback-dm` | Disable Feedback "DmClient" task | ✅ | ✅ | ✅ |
| `task.feedback-dm-scenario` | Disable Feedback "DmClientOnScenarioDownload" task | ✅ | ✅ | ✅ |

## Ads

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `ads.start-suggestions` | No suggested apps in Start | ✅ | ✅ | ✅ |
| `ads.silent-installs` | Stop Windows silently installing promoted apps | ✅ | ✅ | ✅ |
| `ads.tips` | No "tips and suggestions" notifications | ✅ | ✅ | ✅ |
| `ads.start-recs` | No app suggestions in Start (338388) | ✅ | ✅ | ✅ |
| `ads.settings-suggest1` | No suggested content in Settings (353694) | ✅ | ✅ | ✅ |
| `ads.settings-suggest2` | No suggested content in Settings (353696) | ✅ | ✅ | ✅ |
| `ads.welcome` | No "Welcome experience" after updates | ✅ | ✅ | ✅ |
| `ads.lockscreen-tips` | No fun facts/tips on the lock screen | ✅ | ✅ | ✅ |
| `ads.lockscreen-tips2` | No lock screen tips (338387) | ✅ | ✅ | ✅ |
| `ads.soft-landing` | No "get even more out of Windows" tips | ✅ | ✅ | ✅ |
| `ads.finish-setup` | No "Let's finish setting up your device" nag screen | ✅ | ✅ | ✅ |
| `ads.explorer-sync` | No OneDrive/Microsoft 365 ads in File Explorer | ✅ | ✅ | ✅ |
| `ads.start-iris` | No promoted recommendations in Start | ✅ | ✅ | ✅ |

## Search

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `search.bing` | Start menu search looks on this PC only (no Bing web results) | ✅ | ✅ | ✅ |

## Clutter

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `ui.widgets` | Turn off Widgets (news feed runs in the background) | ✅ | ✅ | ✅ |
| `ui.file-extensions` | Show file extensions (safer: you see "invoice.pdf.exe") | ✅ | ✅ | ✅ |

## Background

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `bg.uwp-apps` | Stop Store apps running in the background | ✅ | ✅ | ✅ |
| `bg.search-toggle` | Stop Search running as a background app | ✅ | ✅ | ✅ |
| `bg.delivery-optimization` | Windows Update downloads from Microsoft only, no uploading to other PCs (updates still work) | ✅ | ✅ | ✅ |

## Services

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `svc.maps` | Disable Downloaded Maps Manager | ✅ | ✅ | ✅ |
| `svc.retaildemo` | Disable Retail Demo service | ✅ | ✅ | ✅ |
| `svc.sysmain` | Disable SysMain/Superfetch (frees RAM and disk I/O on weak PCs) | — | — | ✅ |
| `svc.wsearch` | Windows Search indexer only starts when needed (search still works, just slower) | — | — | ✅ |
| `svc.pcasvc` | Program Compatibility Assistant only when needed | — | — | ✅ |
| `svc.trkwks` | Distributed Link Tracking only when needed | — | — | ✅ |

## Gaming

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `game.dvr-capture` | Turn off Game Bar background recording | ✅ | ✅ | ✅ |
| `game.dvr-enabled` | Turn off Game DVR | ✅ | ✅ | ✅ |
| `game.dvr-policy` | Turn off Game DVR (policy) | ✅ | ✅ | ✅ |
| `game.mode` | Make sure Game Mode is ON | ✅ | — | ✅ |
| `game.hags` | Hardware-accelerated GPU scheduling ON (needs a recent GPU + driver) | ✅ | — | — |
| `game.sys-responsiveness` | Reserve less CPU for background multimedia tasks (20% -> 10%) | ✅ | — | — |
| `game.net-throttling` | Turn off multimedia network throttling | ✅ | — | — |
| `game.task-priority` | Raise CPU priority of the Games scheduler class | ✅ | — | — |
| `game.task-category` | Games scheduling category: High | ✅ | — | — |
| `game.task-sfio` | Games I/O priority: High | ✅ | — | — |

## Input

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `input.mouse-speed` | Turn off mouse acceleration ("Enhance pointer precision") - 1:1 aim | ✅ | — | — |
| `input.mouse-t1` | Mouse acceleration threshold 1 off | ✅ | — | — |
| `input.mouse-t2` | Mouse acceleration threshold 2 off | ✅ | — | — |

## Network

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `network.nagle` | Turn off Nagle's algorithm on physical network adapters only (Docker/Hyper-V/VPN adapters untouched) | ✅ | — | — |

## Power

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `power.plan` | Gaming: Ultimate Performance plan. LowSpec: High Performance (desktops only, skipped on laptops) | ✅ | — | ✅ |
| `power.throttling` | Turn off Power Throttling so Windows never parks game threads on slow cores (desktop profile only) | ✅ | — | — |
| `power.hibernate` | Turn off hibernation + Fast Startup on desktops (frees GBs of disk = RAM size, cleaner boots) | ✅ | — | — |

## Visual

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `fx.mode` | Visual effects: custom "best performance" set | ✅ | ✅ | ✅ |
| `fx.mask` | Turn off window/menu animations and fades | ✅ | ✅ | ✅ |
| `fx.fonts` | Keep smooth (ClearType) fonts so text stays readable | ✅ | ✅ | ✅ |
| `fx.minimize` | No minimize/maximize animation | ✅ | ✅ | ✅ |
| `fx.taskbar` | No taskbar animations | ✅ | ✅ | ✅ |
| `fx.peek` | No Aero Peek | ✅ | ✅ | ✅ |
| `fx.menu-delay` | Menus open faster (400ms -> 100ms) | ✅ | ✅ | ✅ |

## Cleanup

| Id | What it does | Gaming | Laptop | Low-spec |
|---|---|:-:|:-:|:-:|
| `cleanup.temp` | Delete temporary files (files in use are skipped) *(one-way)* | ✅ | ✅ | ✅ |

## Apps removed by `apps.bloatware`

3D Builder, 3D Viewer, Print 3D, Mixed Reality Portal, Bing News / Weather / Finance / Sports / Search, Microsoft News, Get Help, Tips, Messaging, Mobile Plans, People, Skype, Wallet, Maps, Office Hub, Solitaire Collection, Feedback Hub, Alarms, Sound Recorder, Phone Link, Groove Music, Movies & TV, Sticky Notes, To Do, Power Automate, Cortana, Dev Home, Copilot app, Microsoft Family, Teams (personal), Windows App (Windows 365), Clipchamp, Disney+, Candy Crush, LinkedIn, Facebook, TikTok.

**OEM extras (only if present):** HP JumpStarts, HP Welcome, HP Registration, HP Connected Music, HP Connected Photo (Snapfish), HP AI Experience Center, Acer Registration, Dell Mobile Connect, Samsung Welcome, Bixby.

**Low-spec only:** also the Xbox app and Xbox overlay / identity components.

**Never removed:** Microsoft Store, Edge, Xbox app on Gaming/Laptop, Teams for work (`MSTeams`), Calculator, Photos, Notepad, Paint, Snipping Tool, Terminal, Camera. OEM apps that control hardware (HP Power Manager, OMEN Command Center, Lenovo Vantage, Dell SupportAssist, MyASUS and similar).
