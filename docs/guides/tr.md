# Kullanım kılavuzu (Türkçe)

> Bu kılavuz yapay zekâ ile çevrilmiştir. Belirsiz bir nokta olursa [İngilizce README](../../README.md) esas alınır. Düzeltmeler memnuniyetle karşılanır.

Windows 11 için 3 profilli gereksizleri kaldırma (debloat) ve optimizasyon betikleri:

| Profil | Kimin için |
|---|---|
| **Gaming** | SSD'li masaüstü oyun bilgisayarı (ör. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Her dizüstü bilgisayar. Güç planı, pil ve sıcaklık ayarlarına dokunulmaz |
| **Low-spec** | Eski veya zayıf bilgisayarlar (4-8 GB RAM, HDD) |

Tüm değişikliklerin listesi: [TWEAKS.md](../TWEAKS.md)

---

## Çalıştırmadan önce (bir kez)

1. Win tuşuna basın, "Geri yükleme noktası oluştur" yazın ve açın.
2. "Sistem Koruması" sekmesinde C: sürücüsü "Açık" görünmelidir.
3. "Kapalı" ise: C:'yi seçin > Yapılandır... > "Sistem korumasını aç" > Uygula > Tamam.

Betik bunu kendisi açmaya çalışır, ama kontrol etmekte fayda var.

---

## Nasıl çalıştırılır

1. GitHub'da: yeşil **Code** düğmesi > **Download ZIP**, ardından arşivi **çıkarın** (ZIP'in içinden çalıştırmayın).
2. **`START-HERE.bat`** dosyasına çift tıklayın ve yönetici iznini onaylayın. "Windows bilgisayarınızı korudu" çıkarsa: **Ek bilgi > Yine de çalıştır**.
3. Önce **Preview** (4, 5 veya 6) seçerek nelerin değişeceğini görün. Önizleme hiçbir şeyi değiştirmez.
4. Profilinizi (1, 2 veya 3) seçin ve 1-3 dakika bekleyin.
5. Tüm değişikliklerin uygulanması için **bilgisayarı yeniden başlatın**.

`gaming-highend`, `laptop-balanced` ve `low-spec` klasörlerindeki betikleri doğrudan da çalıştırabilirsiniz.

---

## Her çalıştırmada ne olur

1. Bir **geri yükleme noktası** oluşturulur ve **doğrulanır**. Başarısız olursa betik devam etmeden önce sorar.
2. İlk değişiklikten önce özgün değer `C:\ProgramData\WinDebloatToolkit\backup.json` dosyasına kaydedilir.
3. Her şey ayrıca `C:\ProgramData\WinDebloatToolkit\logs\` içindeki bir günlüğe yazılır.

Birden çok kez çalıştırmak güvenlidir: yedekteki özgün değerlerin üzerine asla yazılmaz.

---

## Nasıl geri alınır

- **Revert** (menü 7, 8 veya 9 ya da `Revert-<profil>.bat`): önceki değerlerinizi yedekten birebir geri yükler.
- **Sistem Geri Yükleme**: Win + R, `rstrui` yazın, Enter, `WinDebloatToolkit before ...` noktasını seçin.
- **Kaldırılan uygulamaları** Revert yeniden yükleyemez. Revert listeyi gösterir; istediklerinizi Microsoft Store'dan yeniden yükleyin (veya Sistem Geri Yükleme'yi kullanın).

---

## Gelişmiş seçenekler

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: yalnızca nelerin değişeceğini gösterir
- `-Skip network.nagle`: ağ ayarını atlar
- `-Skip input`: fare ivmesini olduğu gibi bırakır

---

## Önemli notlar

- **Görsel efektler** oyunlarda FPS'yi artırmaz; yalnızca masaüstünün daha hızlı hissettirmesini sağlar. Yazı tipleri düzgün kalır (ClearType).
- **SysMain/Superfetch** yalnızca Low-spec'te kapatılır. SSD'de kapatmanın bir faydası yoktur.
- **Low-spec, Xbox bileşenlerini kaldırır**: Game Bar ve bazı Game Pass oyunlarında (Forza vb.) Xbox girişi çalışmaz. Bunları kullanıyorsanız Laptop'u seçin veya `-Skip apps.bloatware` ile çalıştırın.
- **Ağ ayarı (Nagle)** yalnızca fiziksel bağdaştırıcılara (Ethernet/Wi-Fi) uygulanır, asla Docker/WSL/VPN'e uygulanmaz.
- **Hazırda bekletme** yalnızca masaüstlerinde kapatılır (dizüstülerde otomatik atlanır).
- Sonrasında Edge ve Ayarlar "Bazı ayarlar kuruluşunuz tarafından yönetiliyor" gösterebilir. Bu normaldir ve Revert'ten sonra kaybolur.
- Asla dokunulmaz: Windows Update, Defender, güvenlik duvarı, sürücüler, Microsoft Store.
