# Mechup – User Guide

> 3D architectural modeling software for townhouses and villas, for Windows, **free during the Beta period**. Website: https://mechup.org
>
> This is a shortened end-user edition (no command-line, API or source-code parts). Screenshots were taken from Mechup 0.2.11; the 0.2.14 interface only adds the support-chat button. Items marked "not verified" in the text are still awaiting confirmation.
> Tiếng Việt: [HUONG-DAN-VI.md](HUONG-DAN-VI.md)

## 1. Installation

- Download the installer from **https://mechup.org** (the home page has the download buttons). Current version: **0.2.14** (Beta), Windows 10/11 64-bit.
- Verify the SHA-256 of the downloaded file (see the [README](../README.md)):

```powershell
Get-FileHash .\mechup-0.2.14-win64-setup.exe -Algorithm SHA256
```

- Run the installer. It is **not code-signed**, so Windows SmartScreen shows "Windows protected your PC": click **More info** → **Run anyway**. If your browser blocks `.exe`, download the `.zip`.
- Open Mechup and use **File > Open** to load files. **Help > Check for Updates** looks for new versions.

---

## 2. Interface overview

![Full interface](../screenshots/a01-tong-quan.jpg)

*(Screenshot from 0.2.11, with the file `lau-dai.mech` open; numbers 1–8 match the list below.)*

1. **Menu bar**: File, Edit, View, Camera, Draw, Tools, Site, Panel, Window, Help.
2. **Toolbar** (Getting Started): hover over a button to see its name and shortcut.
3. **Scene tab row**: click a name to jump to a saved camera angle.
4. **3D viewport**.
5. **ViewCube**: click/drag to change the viewing direction.
6. **Default Tray** (right column): Instructor, Entity Info, Materials, Components, Styles, Fog, Shadows, Soften Edges, Solid Inspector, Tags, Model Info, Scenes, Outliner. Click a title to expand/collapse.
7. **Status bar** + Measurements box.
8. **Axes**: X red, Y green, Z blue (vertical).

**Mouse** : LMB uses the tool · MMB orbits · Shift+MMB pans · wheel zooms in/out toward the cursor · RMB opens the context menu (Entity Info, Erase, Hide, Unhide All, Make Group, Zoom Extents).

**Camera**: `Camera > Standard Views` (Iso/Top/Bottom/Front/Back/Left/Right), `Previous` (Alt+Left), switch Parallel Projection / Perspective.

---

## 3. Toolbar and the Measurements box

| Group | Button / tool | Key  |
|---|---|---|
| File & undo | New / Open / Save, Undo / Redo | Ctrl+N / Ctrl+O / Ctrl+S, Ctrl+Z / Ctrl+Y |
| Select & paint | Select, Paint, Erase | Space or V; B or I; E |
| Draw | Line, Arc, Rectangle, Circle | L; A; R; C |
| Create volume | Push/Pull, Offset, Follow Me | P; F; U |
| Transform | Move, Rotate, Scale, Array | M (Ctrl = copy); Q; S; Shift+A |
| Measure | Tape (guide), Measure (dimension) | T |
| View | Orbit, Pan, Zoom, Zoom Extents | O; H; Z; Home or Ctrl+F |
| Architecture | Opening (through-wall door/window), Place | D (door), W (window), K (opening), Y (place door; Shift+Y place window) |

**Measurements box** (bottom): type a number then press **Enter** to apply, **Esc** to clear.

| Tool | Type into the box |
|---|---|
| Push/Pull, Offset, Move | distance |
| Line | length |
| Circle | radius |
| Rect | `W x D` (width x depth) |
| Arc | radius then sweep angle (°) |
| Opening (K/D/W) | width → height → depth |
| Rotate | angle (°) · Scale: factor · Array: count |


---

## 4. Inference and axis locking


---

## 5. Push/Pull and the Instructor panel

![Push/Pull + Instructor](../screenshots/a11-push-pull-instructor.jpg)

1. Choose **Push/Pull** (P). The **Instructor** panel shows the tool's guidance.
2. Click a face, move the mouse to set the depth, click again to confirm – or type a number into Measurements and press Enter.
3. Modifier keys listed in the Instructor panel (0.2.11 screenshot): **Ctrl** keeps the original face and creates a new volume; **Alt** stretches instead of extruding a new one; **Ctrl+Z** undoes.


---

## 6. Walls and cutting openings (Opening)

1. Draw the floor plan with Line/Rectangle (type the dimensions), Push/Pull it up into a volume/wall.
2. **Opening** tool: **D** door, **W** window; enter **width → height → depth**.
3. **Place** (Y / Shift+Y): place a door/window component.
4. Menu **Draw ▸ Wall**: wall along a path. Wall styles available in: `tuong_110`, `tuong_220`, `block_200`, `vach_thach_cao`.


---

## 7. PBR materials and Paint

![Materials panel](../screenshots/a03-materials.jpg)

- Open the **Materials** panel → choose a swatch → **Paint** tool (B/I) → click a face.
- Adjust by key : `Ctrl+Alt+[ ]` albedo ±0.05, `Ctrl+Alt+-/=` roughness, `Ctrl+Alt+9/0` metallic, `Ctrl+Alt+O/P` opacity; `Ctrl+Alt+M` rename material; `Ctrl+Alt+Shift+8` add material. Keys 0–9 pick a material.

---

## 8. Styles – 5 display modes

Open the **Styles** panel → **Face Style**: Wireframe, Hidden Line, Shaded, X-ray, Monochrome. **Show** section: Edges, Profiles, Back faces, Hidden geometry, Axes, Scale figure, Beauty shading.

| Shaded | Monochrome | Hidden Line |
|---|---|---|
| ![](../screenshots/a04-styles-shaded.jpg) | ![](../screenshots/a05-styles-monochrome.jpg) | ![](../screenshots/a06-styles-hidden-line.jpg) |

| X-ray | Wireframe |
|---|---|
| ![](../screenshots/a07-styles-xray.jpg) | ![](../screenshots/a08-styles-wireframe.jpg) |

---

## 9. Shadows, Fog, lighting presets

![Shadows](../screenshots/a09-shadows.jpg) ![Fog](../screenshots/a10-fog.jpg)

- **Shadows**: tick *Show shadows*, drag *Time* and *Date*; *Render Lighting* chooses a preset: `exterior_sun`, `overcast`, `interior_warm`, `dusk`, `night` (used for path-trace).
- **Fog**: Off / Light / Medium / Heavy.

---

## 10. Tags

![Tags](../screenshots/a12-tags.jpg)

**Tags** panel: `+` add, `−` delete, pencil edits; the checkbox toggles visibility of the group. Keys : Ctrl+Shift+N add tag, Ctrl+Shift+K assign tag, Ctrl+Shift+U remove tag, Alt+T toggle tag.

---

## 11. Scenes and Outliner

![Scenes + Outliner](../screenshots/a13-scenes-outliner.jpg)

- **Scenes**: `+` adds from the current view, `−` deletes; right-click a scene tab → Add / Update / Rename / Duplicate / Delete. Keys: `,` `.` F3 F4 switch scene; Ctrl+Shift+, adds a scene.
- **Outliner**: tree of nested groups/components.

---

## 12. Components, Model Info, Soften Edges, Solid Inspector

![Components](../screenshots/a14-components.jpg) ![Soften + Solid Inspector](../screenshots/a15-soften-solid.jpg)

- **Components**: library of shared definitions (lighter files).
- **Soften Edges**: choose the angle 15/20/30 (default)/45/60°.

---

## 13. Import / export files

| Format | Import | Export |
|---|---|---|
| `.mech` (native, text) | yes | yes |
| DXF | yes | yes |
| **DWG** (R13…2018+) | **yes (import only)** | **no** |
| OBJ | yes | yes |
| glTF/GLB | yes | yes |
| STL | yes | yes (binary) |
| PLY | yes | yes (ASCII) |

In the app: Ctrl+O opens `.mech` / DXF / OBJ / glTF / STL / PLY; Ctrl+Shift+O merges (merge-import); Ctrl+S / Ctrl+Shift+S save; Ctrl+Shift+E OBJ; Ctrl+Shift+D DXF; Ctrl+Shift+B glTF/GLB; Ctrl+Shift+Y STL; Ctrl+Shift+C PLY . Autosave: `mechup_out\autosave.mech`.

Important notes:
- Exported DXF records units in meters (`INSUNITS=6`).
- Only import files you have the right to use (`docs\LEGAL_IMPORT.md`).

---

## 14. Path-trace

![Path-trace](../screenshots/a16-pathtrace-co-mau.jpg)

- In the app: **F6** path-trace (multi-core), Ctrl+Shift+P raises spp; F5/Ctrl+E exports a still image; F9 opens the last export.
- Presets: `exterior_sun`, `overcast`, `interior_warm`, `dusk`, `night`. Options: `--spp`, `--exposure`, `--size WxH`, `--region x,y,w,h`, `--fast` (4 spp), `--ssaa`.
- Sample path-trace results (the same 5×12 m townhouse model, only one material so the image is simple):

| `exterior_sun` 16 spp | `dusk` |
|---|---|
| ![](../screenshots/c02-pathtrace-exterior-sun.jpg) | ![](../screenshots/c03-pathtrace-dusk.jpg) |


---

## 15. In-app support chat (Help > Support Chat)

- The chat panel carries a warning line: "AI answers can be wrong. Do not send passwords or private files.". Do not type passwords/private files.
- Since 0.2.14: the chat button at the bottom-right of the window (and **Help ▸ Support Chat**) opens a Q&A panel with an AI assistant. **Nothing is sent until you press Send**; only what you type and the version number are sent, processed by the DeepSeek AI service through the mechup.org server, and not stored (see RELEASE-NOTES-0.2.14).

---


## 16. Tips, common problems, limitations

- SmartScreen blocks: click More info → Run anyway; if the browser blocks `.exe` use the `.zip`.
- Extruded by mistake: Ctrl+Z.
- Need a white model with line work: Face Style = Monochrome.

---


| Group | Keys |
|---|---|
| Tools | Space/V Select · A Arc · S Scale · Shift+A Array · C Circle · D Door · W Window · F Offset · K Opening · J Mirror · F2 Split Edge · R Rect · L Line · P Push/Pull · U Follow Me · M Move (Ctrl = copy) · Q Rotate · E Erase · B/I Paint · T Tape · Y Place door (Shift+Y window) |
| Edit | Ctrl+Z/Y undo/redo · Esc cancel · Ctrl+C/V · Ctrl+H hide · Ctrl+Shift+H unhide · Ctrl+G group · Ctrl+Shift+G explode · Delete erase |
| File | Ctrl+N/O/S, Ctrl+Shift+S · Ctrl+Shift+E OBJ · Ctrl+Shift+D DXF · Ctrl+Shift+B glTF · Ctrl+Shift+Y STL · Ctrl+Shift+C PLY · F5/Ctrl+E still · F6 path-trace |
| View | O Orbit · H Pan · Z Zoom · Alt+Left previous view · Home/Ctrl+F fit · F8 ortho · Shift+W walk · F1 help |
| Axis lock | →  X, ←  Y, ↑  Z, ↓ release; Ctrl+1/2/3/0 |


---

