# Panduan penggunaan (Bahasa Indonesia)

> Panduan ini diterjemahkan dengan AI. Jika ada yang kurang jelas, acuannya adalah [README bahasa Inggris](../../README.md). Koreksi sangat diterima.

Skrip debloat dan optimasi untuk Windows 11, dengan 3 profil:

| Profil | Untuk |
|---|---|
| **Gaming** | PC desktop gaming dengan SSD (mis. i5-12400F / RTX 3060 Ti / RAM 32 GB) |
| **Laptop** | Laptop apa pun. Power plan, baterai, dan suhu tidak diubah |
| **Low-spec** | PC lama atau berspesifikasi rendah (RAM 4-8 GB, HDD) |

Daftar lengkap perubahan: [TWEAKS.md](../TWEAKS.md)

---

## Sebelum menjalankan (sekali saja)

1. Tekan Win, ketik "Create a restore point" lalu buka.
2. Di tab "System Protection", drive C: harus berstatus "On".
3. Jika "Off": pilih C: > Configure... > "Turn on system protection" > Apply > OK.

Skrip akan mencoba mengaktifkannya sendiri, tetapi sebaiknya tetap dicek.

---

## Cara menjalankan

1. Di GitHub: tombol hijau **Code** > **Download ZIP**, lalu **ekstrak** arsipnya (jangan jalankan dari dalam ZIP).
2. Klik dua kali **`START-HERE.bat`** dan setujui permintaan administrator. Jika muncul "Windows protected your PC": **More info > Run anyway**.
3. Pilih **Preview** dulu (4, 5, atau 6) untuk melihat apa yang akan berubah. Preview tidak mengubah apa pun.
4. Pilih profil Anda (1, 2, atau 3) dan tunggu 1-3 menit.
5. **Restart PC** agar semua perubahan berlaku.

Anda juga bisa langsung menjalankan skrip di folder `gaming-highend`, `laptop-balanced`, dan `low-spec`.

---

## Yang terjadi setiap kali dijalankan

1. Sebuah **restore point** dibuat lalu **diperiksa**. Jika gagal, skrip bertanya dulu sebelum melanjutkan.
2. Sebelum perubahan pertama, nilai aslinya disimpan ke `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Semuanya juga ditulis ke log di `C:\ProgramData\WinDebloatToolkit\logs\`.

Aman dijalankan berkali-kali: nilai asli di backup tidak pernah ditimpa.

---

## Cara membatalkan

- **Revert** (menu 7, 8, atau 9, atau `Revert-<profil>.bat`): mengembalikan nilai Anda sebelumnya persis dari backup.
- **System Restore**: Win + R, ketik `rstrui`, Enter, pilih restore point `WinDebloatToolkit before ...`.
- **Aplikasi yang dihapus** tidak bisa dipasang ulang oleh Revert. Revert menampilkan daftarnya; pasang ulang yang Anda mau dari Microsoft Store (atau gunakan System Restore).

---

## Opsi lanjutan

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: hanya menampilkan apa yang akan berubah
- `-Skip network.nagle`: melewati tweak jaringan
- `-Skip input`: membiarkan akselerasi mouse seperti semula

---

## Catatan penting

- **Efek visual** tidak menaikkan FPS di game; hanya membuat desktop terasa lebih cepat. Font tetap halus (ClearType).
- **SysMain/Superfetch** hanya dimatikan di Low-spec. Di SSD, mematikannya tidak memberi manfaat.
- **Low-spec menghapus komponen Xbox**: Game Bar dan login Xbox di beberapa game Game Pass (Forza, dll.) tidak akan berfungsi. Jika Anda memakainya, pilih Laptop atau jalankan dengan `-Skip apps.bloatware`.
- **Tweak jaringan (Nagle)** hanya diterapkan pada adapter fisik (Ethernet/Wi-Fi), tidak pada Docker/WSL/VPN.
- **Hibernasi** hanya dimatikan di desktop (dilewati otomatis di laptop).
- Setelahnya, Edge dan Settings mungkin menampilkan "Some settings are managed by your organization". Ini normal dan hilang setelah Revert.
- Tidak pernah diubah: Windows Update, Defender, firewall, driver, Microsoft Store.
