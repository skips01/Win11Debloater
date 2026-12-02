# Hướng dẫn sử dụng (Tiếng Việt)

> Hướng dẫn này được dịch bằng AI. Nếu có điểm chưa rõ, hãy lấy [README tiếng Anh](../../README.md) làm chuẩn. Rất hoan nghênh góp ý sửa lỗi.

Các script dọn dẹp (debloat) và tối ưu cho Windows 11, gồm 3 cấu hình:

| Cấu hình | Dành cho |
|---|---|
| **Gaming** | PC để bàn chơi game có SSD (vd. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Mọi loại laptop. Không đụng đến chế độ nguồn, pin và nhiệt độ |
| **Low-spec** | PC cũ hoặc cấu hình yếu (4-8 GB RAM, HDD) |

Danh sách đầy đủ các thay đổi: [TWEAKS.md](../TWEAKS.md)

---

## Trước khi chạy (chỉ một lần)

1. Nhấn Win, gõ "Create a restore point" rồi mở.
2. Trong tab "System Protection", ổ C: phải hiển thị "On".
3. Nếu là "Off": chọn C: > Configure... > "Turn on system protection" > Apply > OK.

Script sẽ tự bật, nhưng bạn nên kiểm tra lại.

---

## Cách chạy

1. Trên GitHub: nút xanh **Code** > **Download ZIP**, sau đó **giải nén** (đừng chạy trực tiếp trong file ZIP).
2. Nhấp đúp **`START-HERE.bat`** và chấp nhận yêu cầu quyền quản trị. Nếu thấy "Windows protected your PC": **More info > Run anyway**.
3. Chọn **Preview** trước (4, 5 hoặc 6) để xem những gì sẽ thay đổi. Chế độ xem trước không thay đổi gì.
4. Chọn cấu hình của bạn (1, 2 hoặc 3) và chờ 1-3 phút.
5. **Khởi động lại PC** để mọi thay đổi có hiệu lực.

Bạn cũng có thể chạy trực tiếp các script trong thư mục `gaming-highend`, `laptop-balanced` và `low-spec`.

---

## Điều gì xảy ra mỗi lần chạy

1. Một **điểm khôi phục** được tạo và **kiểm tra**. Nếu thất bại, script sẽ hỏi trước khi tiếp tục.
2. Trước thay đổi đầu tiên, giá trị gốc được lưu vào `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Mọi thứ cũng được ghi vào log trong `C:\ProgramData\WinDebloatToolkit\logs\`.

Chạy nhiều lần vẫn an toàn: giá trị gốc trong bản sao lưu không bao giờ bị ghi đè.

---

## Cách hoàn tác

- **Revert** (menu 7, 8 hoặc 9, hoặc `Revert-<cấu hình>.bat`): khôi phục chính xác các giá trị trước đây của bạn từ bản sao lưu.
- **System Restore**: Win + R, gõ `rstrui`, Enter, chọn điểm khôi phục `WinDebloatToolkit before ...`.
- Revert không thể cài lại **ứng dụng đã gỡ**. Revert sẽ in ra danh sách; hãy cài lại những ứng dụng bạn cần từ Microsoft Store (hoặc dùng System Restore).

---

## Tùy chọn nâng cao

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: chỉ hiển thị những gì sẽ thay đổi
- `-Skip network.nagle`: bỏ qua tinh chỉnh mạng
- `-Skip input`: giữ nguyên chế độ tăng tốc chuột

---

## Lưu ý quan trọng

- **Hiệu ứng hình ảnh** không làm tăng FPS trong game; chỉ giúp desktop mượt hơn. Phông chữ vẫn được làm mịn (ClearType).
- **SysMain/Superfetch** chỉ bị tắt ở Low-spec. Trên SSD, tắt nó không có lợi ích gì.
- **Low-spec gỡ các thành phần Xbox**: Game Bar và đăng nhập Xbox trong một số game Game Pass (Forza, v.v.) sẽ không hoạt động. Nếu bạn dùng, hãy chọn Laptop hoặc chạy với `-Skip apps.bloatware`.
- **Tinh chỉnh mạng (Nagle)** chỉ áp dụng cho card mạng vật lý (Ethernet/Wi-Fi), không bao giờ cho Docker/WSL/VPN.
- **Ngủ đông (hibernation)** chỉ bị tắt trên máy để bàn (tự động bỏ qua trên laptop).
- Sau đó, Edge và Settings có thể hiện "Some settings are managed by your organization". Điều này bình thường và sẽ biến mất sau khi Revert.
- Không bao giờ bị thay đổi: Windows Update, Defender, tường lửa, driver, Microsoft Store.
