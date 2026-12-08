# Mechup – Tải về / Download

**Mechup** là phần mềm dựng mô hình kiến trúc 3D (kiểu SketchUp/AutoCAD) cho nhà phố và biệt thự, chạy trên Windows. **Miễn phí trong giai đoạn Beta.**
**Mechup** is 3D architectural modeling software (SketchUp/AutoCAD-style) for townhouses and villas, for Windows. **Free during the Beta period.**

🌐 Website: **https://mechup.org**

![Mechup](screenshots/a01-tong-quan.jpg)

> Đây là kho **phân phối** (link tải, thông tin phiên bản, hướng dẫn, ảnh, thống kê). **Mã nguồn không nằm ở đây.** Tệp cài tải ở [GitHub Releases](https://github.com/transonmta/mechup-download/releases) hoặc mechup.org.
> This is a **distribution** repository (download links, version info, guides, screenshots, statistics). **The source code is not here.** Installers are available from [GitHub Releases](https://github.com/transonmta/mechup-download/releases) or mechup.org.

## Phiên bản hiện tại / Current version: 0.2.14 (Beta, 2026-11-20)

| Tệp / File | Kích thước / Size | SHA-256 | Tải / Download |
|---|---|---|---|
| Bản cài / Installer `mechup-0.2.14-win64-setup.exe` | 12,198,510 B | `942b2e1a9af04d157009840420be1c92f7fd114a5574c773d04af7367fb608c5` | [GitHub](https://github.com/transonmta/mechup-download/releases/download/v0.2.14/mechup-0.2.14-win64-setup.exe) · [mechup.org](https://mechup.org/download/mechup-0.2.14-win64-setup.exe) |
| Bản nén / Zip `mechup-0.2.14-win64.zip` | 11,686,548 B | `948f96c30ce6d15fec6845188e5137d7d2dc7f257290dc3027edd6d8bd22b5da` | [GitHub](https://github.com/transonmta/mechup-download/releases/download/v0.2.14/mechup-0.2.14-win64.zip) · [mechup.org](https://mechup.org/download/mechup-0.2.14-win64.zip) |

Thông tin phiên bản dạng máy đọc: [`version/latest.json`](version/latest.json). Ghi chú phát hành: [`RELEASE-NOTES/`](RELEASE-NOTES/).

## Yêu cầu máy / Requirements
- Windows 10 hoặc 11, 64-bit / Windows 10 or 11, 64-bit. Chưa có bản macOS/Linux / no macOS or Linux build yet.
- Không cần tài khoản hay đăng ký trong giai đoạn Beta / No account needed during Beta.
- Bản cài **chưa có chữ ký số**: Windows SmartScreen có thể cảnh báo, bấm *More info → Run anyway*. Nếu trình duyệt chặn `.exe`, dùng bản `.zip`. / The installer is not code-signed; SmartScreen may warn: *More info → Run anyway*. Use the `.zip` if your browser blocks `.exe`.

## Kiểm tra SHA-256 / Verify SHA-256
```powershell
Get-FileHash .\mechup-0.2.14-win64-setup.exe -Algorithm SHA256
```
Kết quả phải trùng với chuỗi trong bảng trên (PowerShell in chữ HOA, không ảnh hưởng). / The result must match the table above (case-insensitive).

## Hướng dẫn / Guides
- 🇻🇳 [Hướng dẫn sử dụng (Tiếng Việt)](docs/HUONG-DAN-VI.md)
- 🇬🇧 [User guide (English)](docs/HUONG-DAN-EN.md)
- Ảnh giới thiệu / screenshots: [`screenshots/`](screenshots/) (chụp từ bản 0.2.11, giao diện 0.2.14 gần như giống hệt / taken from 0.2.11; the 0.2.14 UI is nearly identical)

| | | |
|---|---|---|
| ![](screenshots/a04-styles-shaded.jpg) | ![](screenshots/a09-shadows.jpg) | ![](screenshots/a16-pathtrace-co-mau.jpg) |

## Lượt tải / Download statistics
Số tổng hợp (không IP/máy/email) trong [`stats/downloads.json`](stats/downloads.json). **Hiện chưa có số liệu** (`null`) – sẽ cập nhật khi có. / Aggregate counts only; **not available yet**.

## Giấy phép / License
Mechup là phần mềm **miễn phí trong giai đoạn Beta**; điều khoản sử dụng do chủ sở hữu công bố tại https://mechup.org. Kho này chỉ chứa tài liệu phân phối, **không chứa mã nguồn**. / Mechup is **free during Beta**; terms are published at https://mechup.org. This repo contains distribution material only, **no source code**.

Hỗ trợ / Support: chat hỗ trợ trên https://mechup.org hoặc trong app (Help ▸ Support Chat).
