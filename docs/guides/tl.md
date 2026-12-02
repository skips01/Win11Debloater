# Gabay sa paggamit (Tagalog)

> Isinalin ang gabay na ito gamit ang AI. Kung may hindi malinaw, ang [README sa Ingles](../../README.md) ang batayan. Malugod na tinatanggap ang mga pagwawasto.

Mga script para sa debloat at optimization ng Windows 11, na may 3 profile:

| Profile | Para sa |
|---|---|
| **Gaming** | Desktop gaming PC na may SSD (hal. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Kahit anong laptop. Hindi ginagalaw ang power plan, baterya at temperatura |
| **Low-spec** | Luma o mahinang PC (4-8 GB RAM, HDD) |

Buong listahan ng mga pagbabago: [TWEAKS.md](../TWEAKS.md)

---

## Bago patakbuhin (isang beses lang)

1. Pindutin ang Win, i-type ang "Create a restore point" at buksan ito.
2. Sa tab na "System Protection", dapat "On" ang drive C:.
3. Kung "Off": piliin ang C: > Configure... > "Turn on system protection" > Apply > OK.

Sinusubukan ng script na i-on ito nang kusa, pero mabuting tingnan mo rin.

---

## Paano patakbuhin

1. Sa GitHub: berdeng **Code** button > **Download ZIP**, tapos **i-extract** ang archive (huwag patakbuhin mula sa loob ng ZIP).
2. I-double-click ang **`START-HERE.bat`** at tanggapin ang hiling na administrator. Kung lumabas ang "Windows protected your PC": **More info > Run anyway**.
3. Piliin muna ang **Preview** (4, 5 o 6) para makita kung ano ang magbabago. Walang binabago ang preview.
4. Piliin ang iyong profile (1, 2 o 3) at maghintay ng 1-3 minuto.
5. **I-restart ang PC** para gumana ang lahat ng pagbabago.

Puwede mo ring direktang patakbuhin ang mga script sa mga folder na `gaming-highend`, `laptop-balanced` at `low-spec`.

---

## Ano ang nangyayari sa bawat pagtakbo

1. Gumagawa ng **restore point** at **sinusuri** kung nagawa ito. Kung pumalya, magtatanong muna ang script bago magpatuloy.
2. Bago ang unang pagbabago, sine-save ang orihinal na value sa `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Lahat ay isinusulat din sa log sa `C:\ProgramData\WinDebloatToolkit\logs\`.

Ligtas itong patakbuhin nang ilang beses: hindi kailanman napapalitan ang orihinal na mga value sa backup.

---

## Paano i-undo

- **Revert** (menu 7, 8 o 9, o `Revert-<profile>.bat`): ibinabalik ang eksaktong dati mong mga value mula sa backup.
- **System Restore**: Win + R, i-type ang `rstrui`, Enter, piliin ang restore point na `WinDebloatToolkit before ...`.
- Hindi maibabalik ng Revert ang **mga tinanggal na app**. Ipinapakita ng Revert ang listahan; i-install muli ang gusto mo mula sa Microsoft Store (o gamitin ang System Restore).

---

## Mga advanced na opsyon

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: ipinapakita lang kung ano ang magbabago
- `-Skip network.nagle`: nilalaktawan ang network tweak
- `-Skip input`: hindi ginagalaw ang mouse acceleration

---

## Mahahalagang paalala

- Hindi tumataas ang FPS sa laro dahil sa **visual effects**; mas mabilis lang ang pakiramdam ng desktop. Nananatiling makinis ang mga font (ClearType).
- Sa Low-spec lang pinapatay ang **SysMain/Superfetch**. Sa SSD, walang pakinabang ang pagpatay nito.
- **Tinatanggal ng Low-spec ang mga bahagi ng Xbox**: hindi na gagana ang Game Bar at Xbox sign-in sa ilang Game Pass na laro (Forza atbp.). Kung ginagamit mo ito, piliin ang Laptop o patakbuhin gamit ang `-Skip apps.bloatware`.
- **Ang network tweak (Nagle)** ay sa mga pisikal na adapter lang (Ethernet/Wi-Fi), hindi sa Docker/WSL/VPN.
- Sa mga desktop lang pinapatay ang **hibernation** (awtomatikong nilalaktawan sa laptop).
- Pagkatapos, maaaring ipakita ng Edge at Settings ang "Some settings are managed by your organization". Normal ito at mawawala pagkatapos ng Revert.
- Hindi kailanman ginagalaw: Windows Update, Defender, firewall, drivers, Microsoft Store.
