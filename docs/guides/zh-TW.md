# 使用指南（繁體中文）

> 本指南由 AI 翻譯。如有不清楚之處，請以[英文 README](../../README.md) 為準。歡迎指正。

適用於 Windows 11 的精簡（debloat）與最佳化腳本，共 3 種設定檔：

| 設定檔 | 適用於 |
|---|---|
| **Gaming** | 配備 SSD 的桌上型電競電腦（例如 i5-12400F / RTX 3060 Ti / 32 GB 記憶體） |
| **Laptop** | 任何筆記型電腦。不更動電源計劃、電池與溫度相關設定 |
| **Low-spec** | 老舊或低階電腦（4-8 GB 記憶體，傳統硬碟） |

完整修改清單：[TWEAKS.md](../TWEAKS.md)

---

## 執行前（只需一次）

1. 按下 Win 鍵，輸入「建立還原點」並開啟。
2. 在「系統保護」分頁中，C: 磁碟應顯示「開啟」。
3. 如果顯示「關閉」：選取 C: > 設定... > 「開啟系統保護」 > 套用 > 確定。

腳本會嘗試自動開啟，但最好自行確認。

---

## 如何執行

1. 在 GitHub 上：按綠色 **Code** 按鈕 > **Download ZIP**，然後**解壓縮**（不要在 ZIP 內直接執行）。
2. 按兩下 **`START-HERE.bat`** 並允許系統管理員權限。若出現「Windows 已保護您的電腦」：按 **其他資訊 > 仍要執行**。
3. 先選 **Preview**（4、5 或 6）查看將會修改的內容。預覽模式不會變更任何東西。
4. 選擇你的設定檔（1、2 或 3），等待 1-3 分鐘。
5. **重新啟動電腦**，讓所有變更生效。

也可以直接執行 `gaming-highend`、`laptop-balanced`、`low-spec` 資料夾中的腳本。

---

## 每次執行時會做什麼

1. 建立一個**還原點**並**確認**建立成功。若失敗，腳本會先詢問你是否繼續。
2. 第一次修改前，原始值會儲存到 `C:\ProgramData\WinDebloatToolkit\backup.json`。
3. 所有輸出也會寫入記錄檔：`C:\ProgramData\WinDebloatToolkit\logs\`。

可以安全地重複執行：備份中的原始值不會被覆寫。

---

## 如何復原

- **Revert**（選單 7、8 或 9，或 `Revert-<設定檔>.bat`）：從備份精確還原你先前的設定。
- **系統還原**：Win + R，輸入 `rstrui`，Enter，選擇 `WinDebloatToolkit before ...` 還原點。
- **已移除的應用程式**無法由 Revert 自動重新安裝。Revert 會列出清單；需要的話請從 Microsoft Store 重新安裝（或使用系統還原）。

---

## 進階選項

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: 只顯示將會變更的內容
- `-Skip network.nagle`: 略過網路調整
- `-Skip input`: 保留滑鼠加速設定不變

---

## 重要說明

- **視覺效果**不會提高遊戲 FPS，只會讓桌面操作更順。字型仍保持平滑（ClearType）。
- **SysMain/Superfetch** 只在 Low-spec 中關閉。在 SSD 上關閉沒有任何好處。
- **Low-spec 會移除 Xbox 元件**：Game Bar 與部分 Game Pass 遊戲（如 Forza）中的 Xbox 登入將無法使用。若你需要，請選 Laptop，或用 `-Skip apps.bloatware` 執行。
- **網路調整（Nagle）**只套用在實體網路卡（乙太網路/Wi-Fi），不會影響 Docker/WSL/VPN。
- **休眠**只在桌上型電腦關閉（筆電會自動略過）。
- 執行後，Edge 與設定可能顯示「部分設定由您的組織管理」。這是正常的，執行 Revert 後就會消失。
- 絕不更動：Windows Update、Defender、防火牆、驅動程式、Microsoft Store。
