# 使用指南（简体中文）

> 本指南由 AI 翻译。如有不清楚之处，请以[英文 README](../../README.md) 为准。欢迎指正。

适用于 Windows 11 的精简（debloat）与优化脚本，共 3 种配置：

| 配置 | 适用于 |
|---|---|
| **Gaming** | 带 SSD 的台式游戏电脑（例如 i5-12400F / RTX 3060 Ti / 32 GB 内存） |
| **Laptop** | 任何笔记本电脑。不改动电源计划、电池和温度相关设置 |
| **Low-spec** | 老旧或低配电脑（4-8 GB 内存，机械硬盘） |

完整修改列表：[TWEAKS.md](../TWEAKS.md)

---

## 运行前（只需一次）

1. 按 Win 键，输入“创建还原点”并打开。
2. 在“系统保护”选项卡中，C: 盘应显示“启用”。
3. 如果显示“关闭”：选择 C: > 配置... > “启用系统保护” > 应用 > 确定。

脚本会尝试自动开启，但最好手动确认一下。

---

## 如何运行

1. 在 GitHub 上：点击绿色 **Code** 按钮 > **Download ZIP**，然后**解压**（不要在 ZIP 内直接运行）。
2. 双击 **`START-HERE.bat`** 并允许管理员权限。如果出现“Windows 已保护你的电脑”：点击 **更多信息 > 仍要运行**。
3. 先选择 **Preview**（4、5 或 6）查看将要修改的内容。预览模式不会做任何更改。
4. 选择你的配置（1、2 或 3），等待 1-3 分钟。
5. **重启电脑**，让所有修改生效。

也可以直接运行 `gaming-highend`、`laptop-balanced`、`low-spec` 文件夹中的脚本。

---

## 每次运行时会发生什么

1. 创建一个**还原点**并**确认**创建成功。如果失败，脚本会先询问你是否继续。
2. 第一次修改前，原始值会保存到 `C:\ProgramData\WinDebloatToolkit\backup.json`。
3. 所有输出还会写入日志：`C:\ProgramData\WinDebloatToolkit\logs\`。

可以安全地多次运行：备份中的原始值不会被覆盖。

---

## 如何撤销

- **Revert**（菜单 7、8 或 9，或 `Revert-<配置>.bat`）：从备份中精确恢复你之前的设置。
- **系统还原**：Win + R，输入 `rstrui`，回车，选择 `WinDebloatToolkit before ...` 还原点。
- **已删除的应用**无法通过 Revert 自动重装。Revert 会列出这些应用；需要的话请从 Microsoft Store 重新安装（或使用系统还原）。

---

## 高级选项

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: 只显示将要修改的内容
- `-Skip network.nagle`: 跳过网络优化
- `-Skip input`: 保留鼠标加速设置不变

---

## 重要说明

- **视觉效果**设置不会提高游戏帧数，只会让桌面操作更流畅。字体仍保持平滑（ClearType）。
- **SysMain/Superfetch** 只在 Low-spec 中关闭。在 SSD 上关闭它没有好处。
- **Low-spec 会删除 Xbox 组件**：Game Bar 以及部分 Game Pass 游戏（如 Forza）中的 Xbox 登录将无法使用。如果你需要，请选择 Laptop，或使用 `-Skip apps.bloatware` 运行。
- **网络优化（Nagle）**只作用于物理网卡（以太网/Wi-Fi），不会影响 Docker/WSL/VPN。
- **休眠**只在台式机上关闭（笔记本会自动跳过）。
- 运行后，Edge 和设置中可能显示“某些设置由你的组织管理”。这是正常的，执行 Revert 后会消失。
- 绝不改动：Windows 更新、Defender、防火墙、驱动程序、Microsoft Store。
