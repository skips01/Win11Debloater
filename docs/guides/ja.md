# 使い方ガイド（日本語）

> このガイドは AI で翻訳されています。不明な点は[英語の README](../../README.md) を正としてください。修正は歓迎します。

Windows 11 向けの不要機能削除（debloat）と最適化のスクリプトです。3 つのプロファイルがあります：

| プロファイル | 対象 |
|---|---|
| **Gaming** | SSD 搭載のデスクトップゲーミング PC（例：i5-12400F / RTX 3060 Ti / メモリ 32 GB） |
| **Laptop** | すべてのノート PC。電源プラン、バッテリー、温度に関する設定は変更しません |
| **Low-spec** | 古い PC や低スペック PC（メモリ 4-8 GB、HDD） |

変更内容の全リスト：[TWEAKS.md](../TWEAKS.md)

---

## 実行前の準備（1 回だけ）

1. Win キーを押し、「復元ポイントの作成」と入力して開きます。
2. 「システムの保護」タブで、C: ドライブが「有効」になっていることを確認します。
3. 「無効」の場合：C: を選択 > 構成... > 「システムの保護を有効にする」 > 適用 > OK。

スクリプトも自動で有効化を試みますが、確認しておくと安心です。

---

## 実行方法

1. GitHub で緑の **Code** ボタン > **Download ZIP** を押し、ZIP を**展開**します（ZIP の中から直接実行しないでください）。
2. **`START-HERE.bat`** をダブルクリックし、管理者権限の確認を許可します。「Windows によって PC が保護されました」と出たら **詳細情報 > 実行** を押します。
3. まず **Preview**（4、5、6）を選んで変更内容を確認します。プレビューでは何も変更されません。
4. プロファイル（1、2、3）を選び、1～3 分待ちます。
5. すべての変更を反映させるため **PC を再起動**します。

`gaming-highend`、`laptop-balanced`、`low-spec` フォルダー内のスクリプトを直接実行することもできます。

---

## 実行のたびに行われること

1. **復元ポイント**を作成し、作成できたかを**確認**します。失敗した場合は続行する前に確認を求めます。
2. 最初に変更する前に、元の値を `C:\ProgramData\WinDebloatToolkit\backup.json` に保存します。
3. 画面の内容はすべて `C:\ProgramData\WinDebloatToolkit\logs\` にログとしても保存されます。

何度実行しても安全です。バックアップ内の元の値が上書きされることはありません。

---

## 元に戻す方法

- **Revert**（メニュー 7、8、9 または `Revert-<プロファイル>.bat`）：バックアップから以前の値を正確に復元します。
- **システムの復元**：Win + R で `rstrui` と入力して Enter、`WinDebloatToolkit before ...` の復元ポイントを選びます。
- **削除したアプリ**は Revert では再インストールできません。Revert が一覧を表示するので、必要なものは Microsoft Store から再インストールしてください（またはシステムの復元を使います）。

---

## 詳細オプション

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: 変更内容を表示するだけ
- `-Skip network.nagle`: ネットワークの調整をスキップ
- `-Skip input`: マウスの加速設定をそのままにする

---

## 重要な注意事項

- **視覚効果**の変更でゲームの FPS は上がりません。デスクトップの操作が軽く感じられるだけです。フォントは滑らかなまま（ClearType）です。
- **SysMain/Superfetch** は Low-spec でのみ無効化されます。SSD では無効にしても効果はありません。
- **Low-spec は Xbox コンポーネントを削除します**：Game Bar や一部の Game Pass ゲーム（Forza など）の Xbox サインインが使えなくなります。必要な場合は Laptop を選ぶか、`-Skip apps.bloatware` を付けて実行してください。
- **ネットワーク調整（Nagle）**は物理アダプター（有線 LAN/Wi-Fi）にのみ適用され、Docker/WSL/VPN には適用されません。
- **休止状態**はデスクトップでのみ無効化されます（ノート PC では自動的にスキップ）。
- 実行後、Edge や設定に「一部の設定は組織によって管理されています」と表示されることがあります。これは正常で、Revert 後に消えます。
- 変更しないもの：Windows Update、Defender、ファイアウォール、ドライバー、Microsoft Store。
