# Mechup – Hướng dẫn sử dụng

> Phần mềm dựng mô hình kiến trúc 3D cho nhà phố & biệt thự, chạy trên Windows, **miễn phí trong giai đoạn Beta**. Website: https://mechup.org
>
> Bản này là bản rút gọn dành cho người dùng cuối (không gồm phần dòng lệnh, API và mã nguồn). Ảnh minh hoạ chụp từ Mechup 0.2.11; giao diện 0.2.14 chỉ khác là có thêm nút chat hỗ trợ. Nhiều mục "chưa kiểm" ghi rõ trong văn bản là còn chờ xác nhận.
> English: [HUONG-DAN-EN.md](HUONG-DAN-EN.md)

## 1. Cài đặt

- Tải bản cài tại **https://mechup.org** (trang chủ có nút tải). Phiên bản hiện tại: **0.2.14** (Beta), Windows 10/11 64-bit.
- Kiểm tra SHA-256 của tệp tải về (xem [README](../README.md)):

```powershell
Get-FileHash .\mechup-0.2.14-win64-setup.exe -Algorithm SHA256
```

- Chạy bản cài. Bản cài **chưa có chữ ký số** nên Windows SmartScreen hiện "Windows protected your PC": bấm **More info** → **Run anyway**. Nếu trình duyệt chặn `.exe`, tải bản `.zip`.
- Mở Mechup, dùng **File > Open** để nạp tệp. Mục **Help > Check for Updates** kiểm tra bản mới.

---

## 2. Giao diện tổng quan

![Toàn cảnh giao diện](../screenshots/a01-tong-quan.jpg)

*(Ảnh chụp 0.2.11, mở tệp `lau-dai.mech`; số 1–8 khớp danh sách dưới.)*

1. **Thanh menu**: File, Edit, View, Camera, Draw, Tools, Site, Panel, Window, Help.
2. **Thanh công cụ** (Getting Started): rê chuột vào nút để xem tên và phím tắt.
3. **Hàng tab Scene**: bấm tên để nhảy tới góc camera đã lưu.
4. **Viewport 3D**.
5. **ViewCube**: bấm/kéo để đổi hướng nhìn.
6. **Default Tray** (cột phải): Instructor, Entity Info, Materials, Components, Styles, Fog, Shadows, Soften Edges, Solid Inspector, Tags, Model Info, Scenes, Outliner. Bấm tiêu đề để mở/thu gọn.
7. **Thanh trạng thái** + ô Measurements.
8. **Trục toạ độ**: X đỏ, Y xanh lá, Z xanh dương (đứng).

**Chuột** : LMB dùng công cụ · MMB xoay · Shift+MMB kéo (pan) · lăn chuột phóng to/thu nhỏ theo con trỏ · RMB mở menu ngữ cảnh (Entity Info, Erase, Hide, Unhide All, Make Group, Zoom Extents).

**Camera**: `Camera > Standard Views` (Iso/Top/Bottom/Front/Back/Left/Right), `Previous` (Alt+Left), chuyển Parallel Projection / Perspective.

---

## 3. Thanh công cụ và ô nhập số đo

| Nhóm | Nút / công cụ | Phím  |
|---|---|---|
| Tệp & hoàn tác | New / Open / Save, Undo / Redo | Ctrl+N / Ctrl+O / Ctrl+S, Ctrl+Z / Ctrl+Y |
| Chọn & tô | Select, Paint, Erase | Space hoặc V; B hoặc I; E |
| Vẽ | Line, Arc, Rectangle, Circle | L; A; R; C |
| Tạo khối | Push/Pull, Offset, Follow Me | P; F; U |
| Biến đổi | Move, Rotate, Scale, Array | M (Ctrl = copy); Q; S; Shift+A |
| Đo đạc | Tape (guide), Measure (kích thước) | T |
| Xem | Orbit, Pan, Zoom, Zoom Extents | O; H; Z; Home hoặc Ctrl+F |
| Kiến trúc | Opening (cửa đi/cửa sổ xuyên tường), Place | D (cửa đi), W (cửa sổ), K (opening), Y (đặt cửa; Shift+Y đặt cửa sổ) |

**Ô Measurements** (góc dưới): gõ số rồi **Enter** để áp dụng, **Esc** để xoá.

| Công cụ | Gõ vào ô |
|---|---|
| Push/Pull, Offset, Move | khoảng cách |
| Line | chiều dài |
| Circle | bán kính |
| Rect | `R x D` (rộng x sâu) |
| Arc | bán kính rồi góc quét (°) |
| Opening (K/D/W) | rộng → cao → sâu |
| Rotate | góc (°) · Scale: hệ số · Array: số lượng |


---

## 4. Inference và khoá trục


---

## 5. Push/Pull và bảng Instructor

![Push/Pull + Instructor](../screenshots/a11-push-pull-instructor.jpg)

1. Chọn **Push/Pull** (P). Bảng **Instructor** hiện hướng dẫn công cụ.
2. Bấm vào một mặt, rê chuột để đặt độ sâu, bấm lần nữa để xác nhận – hoặc gõ số vào Measurements rồi Enter.
3. Phím bổ trợ ghi trong bảng Instructor (ảnh 0.2.11): **Ctrl** giữ mặt gốc và tạo khối mới; **Alt** kéo giãn thay vì đùn mới; **Ctrl+Z** hoàn tác.


---

## 6. Tường và cắt cửa (Opening)

1. Vẽ mặt bằng bằng Line/Rectangle (gõ kích thước), Push/Pull lên thành khối/tường.
2. Công cụ **Opening**: **D** cửa đi, **W** cửa sổ; nhập **rộng → cao → sâu**.
3. **Place** (Y / Shift+Y): đặt component cửa/cửa sổ.
4. Menu **Draw ▸ Wall**: tường theo đường. Loại tường (wall style) có sẵn trong: `tuong_110`, `tuong_220`, `block_200`, `vach_thach_cao`.


---

## 7. Vật liệu PBR và Paint

![Bảng Materials](../screenshots/a03-materials.jpg)

- Mở bảng **Materials** → chọn ô → công cụ **Paint** (B/I) → bấm mặt.
- Chỉnh bằng phím : `Ctrl+Alt+[ ]` albedo ±0.05, `Ctrl+Alt+-/=` roughness, `Ctrl+Alt+9/0` metallic, `Ctrl+Alt+O/P` opacity; `Ctrl+Alt+M` đổi tên vật liệu; `Ctrl+Alt+Shift+8` thêm vật liệu. Phím 0–9 chọn vật liệu.

---

## 8. Styles – 5 kiểu hiển thị

Mở bảng **Styles** → **Face Style**: Wireframe, Hidden Line, Shaded, X-ray, Monochrome. Mục **Show**: Edges, Profiles, Back faces, Hidden geometry, Axes, Scale figure, Beauty shading.

| Shaded | Monochrome | Hidden Line |
|---|---|---|
| ![](../screenshots/a04-styles-shaded.jpg) | ![](../screenshots/a05-styles-monochrome.jpg) | ![](../screenshots/a06-styles-hidden-line.jpg) |

| X-ray | Wireframe |
|---|---|
| ![](../screenshots/a07-styles-xray.jpg) | ![](../screenshots/a08-styles-wireframe.jpg) |

---

## 9. Shadows, Fog, preset ánh sáng

![Shadows](../screenshots/a09-shadows.jpg) ![Fog](../screenshots/a10-fog.jpg)

- **Shadows**: tích *Show shadows*, kéo *Time* và *Date*; *Render Lighting* chọn preset: `exterior_sun`, `overcast`, `interior_warm`, `dusk`, `night` (dùng khi path-trace).
- **Fog**: Off / Light / Medium / Heavy.

---

## 10. Tags

![Tags](../screenshots/a12-tags.jpg)

Bảng **Tags**: `+` thêm, `−` xoá, bút sửa; ô tích bật/tắt hiển thị nhóm. Phím : Ctrl+Shift+N thêm tag, Ctrl+Shift+K gán tag, Ctrl+Shift+U bỏ tag, Alt+T bật/tắt tag.

---

## 11. Scenes và Outliner

![Scenes + Outliner](../screenshots/a13-scenes-outliner.jpg)

- **Scenes**: `+` thêm từ góc nhìn hiện tại, `−` xoá; chuột phải tab scene → Add / Update / Rename / Duplicate / Delete. Phím: `,` `.` F3 F4 chuyển scene; Ctrl+Shift+, thêm scene.
- **Outliner**: cây group/component lồng nhau.

---

## 12. Components, Model Info, Soften Edges, Solid Inspector

![Components](../screenshots/a14-components.jpg) ![Soften + Solid Inspector](../screenshots/a15-soften-solid.jpg)

- **Components**: thư viện định nghĩa dùng chung (file nhẹ hơn). 
- **Soften Edges**: chọn góc 15/20/30(mặc định)/45/60°.

---

## 13. Nhập / xuất file

| Định dạng | Nhập | Xuất |
|---|---|---|
| `.mech` (gốc, văn bản) | có | có |
| DXF | có | có |
| **DWG** (R13…2018+) | **có (chỉ nhập)** | **không** |
| OBJ | có | có |
| glTF/GLB | có | có |
| STL | có | có (nhị phân) |
| PLY | có | có (ASCII) |

Trong app: Ctrl+O mở `.mech` / DXF / OBJ / glTF / STL / PLY; Ctrl+Shift+O gộp (merge-import); Ctrl+S / Ctrl+Shift+S lưu; Ctrl+Shift+E OBJ; Ctrl+Shift+D DXF; Ctrl+Shift+B glTF/GLB; Ctrl+Shift+Y STL; Ctrl+Shift+C PLY . Tự lưu: `mechup_out\autosave.mech`.

Lưu ý quan trọng:
- DXF xuất ghi đơn vị mét (`INSUNITS=6`).
- Chỉ nhập tệp bạn có quyền dùng (`docs\LEGAL_IMPORT.md`).

---

## 14. Path-trace

![Path-trace](../screenshots/a16-pathtrace-co-mau.jpg)

- Trong app: **F6** path-trace (đa nhân), Ctrl+Shift+P tăng spp; F5/Ctrl+E xuất ảnh still; F9 mở tệp xuất gần nhất.
- Preset: `exterior_sun`, `overcast`, `interior_warm`, `dusk`, `night`. Tuỳ chọn: `--spp`, `--exposure`, `--size WxH`, `--region x,y,w,h`, `--fast` (4 spp), `--ssaa`.
- Ảnh path-trace mẫu (cùng mô hình nhà phố 5×12 m, chỉ một vật liệu nên ảnh còn đơn giản):

| `exterior_sun` 16 spp | `dusk` |
|---|---|
| ![](../screenshots/c02-pathtrace-exterior-sun.jpg) | ![](../screenshots/c03-pathtrace-dusk.jpg) |


---

## 15. Chat hỗ trợ trong app (Help > Support Chat)

- Khung chat có dòng cảnh báo: "AI answers can be wrong. Do not send passwords or private files.". Đừng gõ mật khẩu/tệp riêng tư.
- Từ 0.2.14: nút chat ở góc dưới bên phải cửa sổ (và **Help ▸ Support Chat**) mở khung hỏi đáp với trợ lý AI. **Không gửi gì cho tới khi bấm Send**; chỉ gửi nội dung bạn gõ và số phiên bản, xử lý bởi dịch vụ AI DeepSeek qua máy chủ mechup.org, không được lưu lại (xem RELEASE-NOTES-0.2.14).

---


## 16. Mẹo, lỗi thường gặp, giới hạn

- SmartScreen chặn: bấm More info → Run anyway; nếu trình duyệt chặn `.exe` dùng `.zip`.
- Nhầm khi đùn: Ctrl+Z.
- Cần bản trắng có nét: Face Style = Monochrome.

---

## Phụ lục. Phím tắt chính (chưa thử từng phím trong app)

| Nhóm | Phím |
|---|---|
| Công cụ | Space/V Select · A Arc · S Scale · Shift+A Array · C Circle · D Door · W Window · F Offset · K Opening · J Mirror · F2 Split Edge · R Rect · L Line · P Push/Pull · U Follow Me · M Move (Ctrl = copy) · Q Rotate · E Erase · B/I Paint · T Tape · Y Place door (Shift+Y window) |
| Edit | Ctrl+Z/Y undo/redo · Esc huỷ · Ctrl+C/V · Ctrl+H ẩn · Ctrl+Shift+H hiện lại · Ctrl+G group · Ctrl+Shift+G explode · Delete xoá |
| File | Ctrl+N/O/S, Ctrl+Shift+S · Ctrl+Shift+E OBJ · Ctrl+Shift+D DXF · Ctrl+Shift+B glTF · Ctrl+Shift+Y STL · Ctrl+Shift+C PLY · F5/Ctrl+E still · F6 path-trace |
| View | O Orbit · H Pan · Z Zoom · Alt+Left view trước · Home/Ctrl+F fit · F8 ortho · Shift+W walk · F1 trợ giúp |
| Khoá trục | →  X, ←  Y, ↑  Z, ↓ thả; Ctrl+1/2/3/0 |


---

