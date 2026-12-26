# modern ui — Modern UI Theme for Godot 4.8+


<p align="center">
  <a href="https://godotengine.org/download/windows/">
	  <img alt="Static Badge" src="https://img.shields.io/badge/Godot-4.8%2B-blue">
  </a>

  <a href="LICENSE">
	<img alt="GitHub License" src="https://img.shields.io/github/license/AdvanceControl/GodotModernUI">
  </a>
</p>

A clean, modern, low eye-strain UI theme addon for **Godot 4.8+** featuring **Dark** and **Light** variants for both **runtime games/apps** and the **Godot Editor**, complete coverage of all 69 Godot 4.8 `ThemeDB` control types (including RTL mirrored icons & styleboxes), 210 custom vector SVG icons, 13 native Godot 4.8 `Theme` UI sound effects, and an open-source multilingual variable font stack.

## Branches & Minimum Godot Version

| Branch | Minimum Godot Version | Audio SFX | FoldableContainer | Notes |
| :--- | :---: | :---: | :---: | :--- |
| [`main`](https://github.com/AdvanceControl/GodotModernUI/tree/main) *(this branch)* | **Godot 4.8+** | Yes (13 native `Theme` SFX) | Yes | Full edition with Godot 4.8 native `Theme.set_sound()` audio, verified on **Godot 4.8** with **0 warnings / 0 errors** |
| [`4.5`](https://github.com/AdvanceControl/GodotModernUI/tree/4.5) | **Godot 4.5+** | No | Yes | No-audio edition with full Godot 4.5+ controls (`FoldableContainer`, etc.), verified with **0 warnings / 0 errors** |
| [`4.1`](https://github.com/AdvanceControl/GodotModernUI/tree/4.1) | **Godot 4.1+** | No | No (demo) | Verified on **Godot 4.1.0** with **0 warnings / 0 errors** (both editor & runtime) |

---

## Preview

### Runtime Theme

| Before (Godot Default) | After (modern ui Dark) |
| :---: | :---: |
| ![Default](images/default.png) | ![Runtime Dark](images/drak.png) |

| Before (Godot Default) | After (modern ui Light) |
| :---: | :---: |
| ![Default](images/default.png) | ![Runtime Light](images/light.png) |

### Editor Theme

| Before (Godot Default Dark) | After (modern ui Editor Dark) |
| :---: | :---: |
| ![Default Editor Dark](images/default_editor_drak.png) | ![Editor Dark](images/editor_drak.png) |

| Before (Godot Default Light) | After (modern ui Editor Light) |
| :---: | :---: |
| ![Default Editor Light](images/default_editor_light.png) | ![Editor Light](images/editor_light.png) |

### Editor Light
![Editor Dark](images/editor_light.png)

---

## Features

- **4 Ready-to-Use Themes**
  - Runtime Dark / Light: `addons/modern_ui/themes/modern_ui_dark.tres`, `addons/modern_ui/themes/modern_ui_light.tres`
  - Editor Dark / Light: `addons/modern_ui/themes/modern_ui_editor_dark.tres`, `addons/modern_ui/themes/modern_ui_editor_light.tres` (compact editor density + `EditorStyles` / `EditorInspector` / `EditorProperty` / `EditorFonts`, preserving Godot's built-in `EditorIcons`)
- **100% Godot 4.8 Control Coverage**
  - Every `ThemeDB` type styled (`Button`, `CheckBox`, `CheckButton`, `OptionButton`, `FoldableContainer`, `TabBar`, `TabContainer`, `Tree`, `ItemList`, `LineEdit`, `TextEdit`, `CodeEdit`, `ColorPicker`, `FileDialog`, `GraphEdit` / `GraphNode` / `GraphFrame`, `PopupMenu`, `SpinBox`, `Slider`, `ScrollBar`, `VirtualJoystick`, `Window`, etc.)
  - Full RTL mirrored variants (`CheckButton`, `OptionButton`, `FoldableContainer`, `PopupMenu`, `Tree`)
  - Bonus modern `TypeVariation`s: `PrimaryButton`, `SuccessButton`, `DangerButton`, `GhostButton`, `CardPanel`, `MutedLabel`, `BadgeLabel`
- **Native Godot 4.8 Theme Sounds**
  - 13 original royalty-free `.wav` tactile UI micro-SFX bound across 103 native `Theme.set_sound()` slots — zero playback boilerplate needed.
- **Open-Source Multilingual Fonts (SIL OFL 1.1)**
  - **Inter** (Variable `opsz,wght` + Italic) — Latin, Cyrillic, Greek, Vietnamese
  - **JetBrains Mono** (Variable `wght`) — `CodeEdit` & `RichTextLabel` monospace
  - **Noto Sans SC** (optically balanced CJK weights 450–750) — Simplified/Traditional Chinese, CJK, Japanese Kana
  - **Noto Sans Arabic**, **Noto Sans Hebrew**, **Noto Sans Thai**, **Noto Sans Devanagari**, **Noto Sans Symbols 2**

---

## Installation

1. Copy the `addons/modern_ui` folder from this repository into your Godot project root (`res://addons/modern_ui/`).
2. Open **Project → Project Settings → Plugins** and enable **modern ui**.
3. Use **Project → Tools** for one-click setup:
   - `modern ui: Apply Dark Theme to Project` / `Apply Light Theme to Project`
   - `modern ui: Apply Editor Dark Theme` / `Apply Editor Light Theme` / `Reset Editor Theme to Default`
   - To rebuild themes after customizing palettes, open `addons/modern_ui/modern_ui_builder.gd` in the Script Editor and run it (`Ctrl+Shift+X` / **File → Run**).
4. Runtime switching in GDScript:
   ```gdscript
   ModernUI.apply_dark(self)
   ModernUI.apply_light(self)
   ModernUI.toggle(self)
   ```

---

## License

- **Code, Themes, SVG Icons & Synthesized Audio**: [MIT License](LICENSE) — Copyright (c) 2026 AdvanceControl.
- **Bundled Fonts** (`addons/modern_ui/fonts/*.ttf`): [SIL Open Font License 1.1](addons/modern_ui/fonts/OFL.txt) (Inter, JetBrains Mono, Google Noto Sans family).
