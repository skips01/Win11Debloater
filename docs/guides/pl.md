# Instrukcja (Polski)

> Ta instrukcja została przetłumaczona przy pomocy AI. W razie wątpliwości obowiązuje [README po angielsku](../../README.md). Poprawki mile widziane.

Skrypty do odchudzania (debloat) i optymalizacji Windows 11, z 3 profilami:

| Profil | Dla kogo |
|---|---|
| **Gaming** | Stacjonarny PC do gier z dyskiem SSD (np. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Dowolny laptop. Plan zasilania, bateria i temperatury pozostają bez zmian |
| **Low-spec** | Stare lub słabe komputery (4-8 GB RAM, HDD) |

Pełna lista zmian: [TWEAKS.md](../TWEAKS.md)

---

## Przed uruchomieniem (jednorazowo)

1. Naciśnij Win, wpisz „Utwórz punkt przywracania” i otwórz.
2. Na karcie „Ochrona systemu” dysk C: powinien mieć stan „Włączona”.
3. Jeśli jest „Wyłączona”: zaznacz C: > Konfiguruj... > „Włącz ochronę systemu” > Zastosuj > OK.

Skrypt próbuje włączyć ją sam, ale warto to sprawdzić.

---

## Jak uruchomić

1. Na GitHubie: zielony przycisk **Code** > **Download ZIP**, a potem **rozpakuj** archiwum (nie uruchamiaj z wnętrza ZIP).
2. Kliknij dwukrotnie **`START-HERE.bat`** i zaakceptuj prośbę o uprawnienia administratora. Jeśli pojawi się „System Windows ochronił ten komputer”: **Więcej informacji > Uruchom mimo to**.
3. Najpierw wybierz **Preview** (4, 5 lub 6), aby zobaczyć, co się zmieni. Podgląd niczego nie zmienia.
4. Wybierz swój profil (1, 2 lub 3) i poczekaj 1-3 minuty.
5. **Uruchom ponownie komputer**, aby wszystkie zmiany zadziałały.

Możesz też uruchamiać skrypty bezpośrednio z folderów `gaming-highend`, `laptop-balanced` i `low-spec`.

---

## Co dzieje się przy każdym uruchomieniu

1. Tworzony jest **punkt przywracania** i **sprawdzane** jest, czy powstał. Jeśli się nie uda, skrypt zapyta przed kontynuacją.
2. Przed pierwszą zmianą oryginalna wartość jest zapisywana w `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Wszystko trafia też do logu w `C:\ProgramData\WinDebloatToolkit\logs\`.

Można bezpiecznie uruchamiać wielokrotnie: oryginalne wartości w kopii zapasowej nigdy nie są nadpisywane.

---

## Jak cofnąć zmiany

- **Revert** (menu 7, 8 lub 9 albo `Revert-<profil>.bat`): przywraca dokładnie Twoje poprzednie wartości z kopii zapasowej.
- **Przywracanie systemu**: Win + R, wpisz `rstrui`, Enter, wybierz punkt `WinDebloatToolkit before ...`.
- **Usuniętych aplikacji** Revert nie zainstaluje ponownie. Revert wyświetla ich listę; zainstaluj potrzebne z Microsoft Store (albo użyj Przywracania systemu).

---

## Opcje zaawansowane

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: tylko pokazuje, co by się zmieniło
- `-Skip network.nagle`: pomija optymalizację sieci
- `-Skip input`: zostawia akcelerację myszy bez zmian

---

## Ważne uwagi

- **Efekty wizualne** nie zwiększają FPS w grach; pulpit po prostu działa szybciej. Czcionki pozostają wygładzone (ClearType).
- **SysMain/Superfetch** jest wyłączany tylko w Low-spec. Na dysku SSD wyłączenie go nic nie daje.
- **Low-spec usuwa komponenty Xbox**: Game Bar i logowanie Xbox w niektórych grach z Game Pass (Forza itp.) przestaną działać. Jeśli z nich korzystasz, wybierz Laptop albo uruchom z `-Skip apps.bloatware`.
- **Optymalizacja sieci (Nagle)** dotyczy tylko fizycznych kart sieciowych (Ethernet/Wi-Fi), nigdy Docker/WSL/VPN.
- **Hibernacja** jest wyłączana tylko na komputerach stacjonarnych (na laptopach pomijana automatycznie).
- Potem Edge i Ustawienia mogą pokazywać „Niektóre ustawienia są zarządzane przez Twoją organizację”. To normalne i znika po Revert.
- Nigdy nie są zmieniane: Windows Update, Defender, zapora, sterowniki, Microsoft Store.
