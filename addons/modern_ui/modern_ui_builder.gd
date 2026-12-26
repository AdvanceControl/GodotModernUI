@tool
class_name ModernUIBuilder
extends EditorScript


func _run() -> void:
	var result := build_and_save_all()
	EditorInterface.get_resource_filesystem().scan()
	print("[modern ui] Rebuilt all themes: ", result)

const ADDON_ROOT := "res://addons/modern_ui"
const FONTS_DIR := ADDON_ROOT + "/fonts"
const ICONS_DIR := ADDON_ROOT + "/icons"
const SOUNDS_DIR := ADDON_ROOT + "/sounds"
const THEMES_DIR := ADDON_ROOT + "/themes"

const DARK_THEME_PATH := THEMES_DIR + "/modern_ui_dark.tres"
const LIGHT_THEME_PATH := THEMES_DIR + "/modern_ui_light.tres"
const EDITOR_DARK_THEME_PATH := (
		THEMES_DIR
		+ "/modern_ui_editor_dark.tres"
)
const EDITOR_LIGHT_THEME_PATH := (
		THEMES_DIR
		+ "/modern_ui_editor_light.tres"
)
# OpenType 'wght' tag (TextServer.name_to_tag("wght"))
const OT_TAG_WGHT := 2_003_265_652


static func get_dark_palette() -> Dictionary:
	return {
		"variant": "dark",
		"canvas": Color("#0F1117"),
		"surface_1": Color("#161922"),
		"surface_2": Color("#1C202B"),
		"surface_3": Color("#232836"),
		"surface_hover": Color("#2B3142"),
		"surface_pressed": Color("#181C26"),
		"surface_disabled": Color("#151821"),
		"surface_overlay": Color("#191D28"),
		"border_subtle": Color("#262C3B"),
		"border_default": Color("#333B50"),
		"border_hover": Color("#495470"),
		"border_disabled": Color("#232836"),
		"accent": Color("#5B8DEF"),
		"accent_hover": Color("#74A0F7"),
		"accent_pressed": Color("#4676D8"),
		"accent_subtle": Color("#5B8DEF33"),
		"accent_subtle_hover": Color("#5B8DEF4D"),
		"accent_focus": Color("#5B8DEFCC"),
		"text_primary": Color("#ECEFF6"),
		"text_secondary": Color("#A6B0C6"),
		"text_muted": Color("#6B748C"),
		"text_disabled": Color("#525A6E"),
		"text_on_accent": Color("#FFFFFF"),
		"success": Color("#3DD68C"),
		"success_hover": Color("#52E09B"),
		"success_pressed": Color("#2BBF77"),
		"warning": Color("#F5B951"),
		"danger": Color("#F26D7D"),
		"danger_hover": Color("#F78593"),
		"danger_pressed": Color("#D95364"),
		"info": Color("#56C2F5"),
		"shadow": Color(0.0, 0.0, 0.0, 0.42),
		"shadow_soft": Color(0.0, 0.0, 0.0, 0.24),
		"selection": Color("#5B8DEF44"),
		"current_line": Color("#FFFFFF0A"),
		"word_hl": Color("#5B8DEF2B"),
		"search_hl": Color("#F5B95140"),
		"search_border": Color("#F5B951B3"),
		"grid_major": Color("#FFFFFF14"),
		"grid_minor": Color("#FFFFFF08"),
		"folder_icon": Color("#6FA0F5"),
		"file_icon": Color("#B4BFD6"),
		"guide": Color("#FFFFFF12"),
		"table_odd": Color("#FFFFFF06"),
		"table_even": Color("#FFFFFF0C"),
	}


static func get_light_palette() -> Dictionary:
	return {
		"variant": "light",
		"canvas": Color("#F4F6FA"),
		"surface_1": Color("#FFFFFF"),
		"surface_2": Color("#F8FAFC"),
		"surface_3": Color("#FFFFFF"),
		"surface_hover": Color("#EEF2F8"),
		"surface_pressed": Color("#E2E8F2"),
		"surface_disabled": Color("#F1F4F9"),
		"surface_overlay": Color("#FFFFFF"),
		"border_subtle": Color("#E4E9F2"),
		"border_default": Color("#CFD7E6"),
		"border_hover": Color("#A9B6CE"),
		"border_disabled": Color("#E2E7F0"),
		"accent": Color("#3B6FE0"),
		"accent_hover": Color("#2F5FCA"),
		"accent_pressed": Color("#254EB0"),
		"accent_subtle": Color("#3B6FE022"),
		"accent_subtle_hover": Color("#3B6FE038"),
		"accent_focus": Color("#3B6FE0B8"),
		"text_primary": Color("#171C28"),
		"text_secondary": Color("#4A556B"),
		"text_muted": Color("#8591A8"),
		"text_disabled": Color("#A4AEBF"),
		"text_on_accent": Color("#FFFFFF"),
		"success": Color("#1FA866"),
		"success_hover": Color("#199459"),
		"success_pressed": Color("#137D4A"),
		"warning": Color("#D98A1A"),
		"danger": Color("#DC4558"),
		"danger_hover": Color("#C93447"),
		"danger_pressed": Color("#B0283A"),
		"info": Color("#1E8FD5"),
		"shadow": Color(0.08, 0.12, 0.22, 0.14),
		"shadow_soft": Color(0.08, 0.12, 0.22, 0.08),
		"selection": Color("#3B6FE038"),
		"current_line": Color("#3B6FE00D"),
		"word_hl": Color("#3B6FE020"),
		"search_hl": Color("#F5B9514D"),
		"search_border": Color("#D98A1AB3"),
		"grid_major": Color("#171C2816"),
		"grid_minor": Color("#171C280A"),
		"folder_icon": Color("#3B6FE0"),
		"file_icon": Color("#5C677D"),
		"guide": Color("#171C2812"),
		"table_odd": Color("#171C2805"),
		"table_even": Color("#171C280A"),
	}


static func build_and_save_all() -> Dictionary:
	DirAccess.make_dir_recursive_absolute(
			ProjectSettings.globalize_path(THEMES_DIR)
	)
	var fonts := build_and_save_fonts()
	var dark_p := get_dark_palette()
	var light_p := get_light_palette()
	var dark_theme := build_theme(dark_p, fonts)
	var light_theme := build_theme(light_p, fonts)
	var editor_dark := build_editor_theme(dark_p, fonts)
	var editor_light := build_editor_theme(light_p, fonts)
	var err_d := ResourceSaver.save(dark_theme, DARK_THEME_PATH)
	var err_l := ResourceSaver.save(
			light_theme,
			LIGHT_THEME_PATH
	)
	var err_ed := ResourceSaver.save(
			editor_dark,
			EDITOR_DARK_THEME_PATH
	)
	var err_el := ResourceSaver.save(
			editor_light,
			EDITOR_LIGHT_THEME_PATH
	)
	return {
		"dark_err": err_d,
		"light_err": err_l,
		"editor_dark_err": err_ed,
		"editor_light_err": err_el,
		"dark_types": dark_theme.get_type_list().size(),
		"light_types": light_theme.get_type_list().size(),
		"editor_dark_types": editor_dark.get_type_list().size(),
		"editor_light_types": editor_light.get_type_list().size(),
	}


static func _load_font_file(filename: String) -> Font:
	var path := FONTS_DIR + "/" + filename
	if ResourceLoader.exists(path):
		return ResourceLoader.load(path) as Font
	return null


static func _make_variation(
		base: Font,
		fallbacks: Array[Font],
		weight: int,
		italic_slant: float = 0.0
) -> FontVariation:
	var fv := FontVariation.new()
	fv.base_font = base
	fv.variation_opentype = { OT_TAG_WGHT: weight }
	if absf(italic_slant) > 0.001:
		fv.variation_transform = Transform2D(
				Vector2(1.0, 0.0),
				Vector2(italic_slant, 1.0),
				Vector2.ZERO
		)
	if not fallbacks.is_empty():
		fv.fallbacks = fallbacks
	return fv


static func build_and_save_fonts() -> Dictionary:
	var inter_reg := _load_font_file("Inter-Regular.ttf")
	var inter_ita := _load_font_file("Inter-Italic.ttf")
	var jb_mono := _load_font_file("JetBrainsMono-Regular.ttf")

	var fallback_files := [
		"NotoSansSC-Variable.ttf",
		"NotoSansArabic-Variable.ttf",
		"NotoSansHebrew-Variable.ttf",
		"NotoSansThai-Variable.ttf",
		"NotoSansDevanagari-Variable.ttf",
		"NotoSansSymbols2-Regular.ttf",
	]

	var make_fb_chain := func(weight: int) -> Array[Font]:
		var arr: Array[Font] = []
		for fn in fallback_files:
			var f := _load_font_file(fn)
			if f == null:
				continue
			if fn.contains("Variable"):
				var fv := FontVariation.new()
				fv.base_font = f
				# CJK strokes look optically slightly lighter at 400; bump by +50 to match Inter
				var fb_weight := (
						mini(
								weight + 50,
								800
						) if fn == "NotoSansSC-Variable.ttf"
						else weight
				)
				fv.variation_opentype = {
					OT_TAG_WGHT: fb_weight,
				}
				arr.append(fv)
			else:
				arr.append(f)
		return arr

	var fb_400: Array[Font] = make_fb_chain.call(400)
	var fb_500: Array[Font] = make_fb_chain.call(500)
	var fb_600: Array[Font] = make_fb_chain.call(600)
	var fb_700: Array[Font] = make_fb_chain.call(700)

	var defs := {
		"regular": _make_variation(inter_reg, fb_400, 400),
		"medium": _make_variation(inter_reg, fb_500, 500),
		"semibold": _make_variation(inter_reg, fb_600, 600),
		"bold": _make_variation(inter_reg, fb_700, 700),
		"italic": _make_variation(
				inter_ita if inter_ita else inter_reg,
				fb_400,
				400
		),
		"bold_italic": _make_variation(
				inter_ita if inter_ita else inter_reg,
				fb_700,
				700
		),
		"mono": _make_variation(
				jb_mono if jb_mono else inter_reg,
				fb_400,
				400
		),
	}

	var loaded := {}
	for key in defs:
		var save_path := (
				"%s/lumina_font_%s.tres"
				% [FONTS_DIR, key]
		)
		ResourceSaver.save(defs[key], save_path)
		loaded[key] = ResourceLoader.load(save_path) as Font
	return loaded


static func _icon(variant: String, name: String) -> Texture2D:
	var path := "%s/%s/%s.svg" % [ICONS_DIR, variant, name]
	if ResourceLoader.exists(path):
		return ResourceLoader.load(path) as Texture2D
	return null


static func _sound(name: String) -> AudioStream:
	var path := "%s/%s.wav" % [SOUNDS_DIR, name]
	if ResourceLoader.exists(path):
		return ResourceLoader.load(path) as AudioStream
	return null


static func _empty_icon() -> Texture2D:
	return ImageTexture.new()


static func _sb_flat(
		bg: Color,
		border: Color = Color.TRANSPARENT,
		border_w: int = 0,
		radius: int = 6,
		pad_l: float = 10.0,
		pad_t: float = 6.0,
		pad_r: float = 10.0,
		pad_b: float = 6.0,
		shadow: Color = Color.TRANSPARENT,
		shadow_size: int = 0,
		shadow_offset: Vector2 = Vector2.ZERO
) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.anti_aliasing = true
	sb.anti_aliasing_size = 1.0
	sb.corner_detail = 8
	if border_w > 0:
		sb.border_color = border
		sb.set_border_width_all(border_w)
	if radius > 0:
		sb.set_corner_radius_all(radius)
	sb.content_margin_left = pad_l
	sb.content_margin_top = pad_t
	sb.content_margin_right = pad_r
	sb.content_margin_bottom = pad_b
	if shadow_size > 0:
		sb.shadow_color = shadow
		sb.shadow_size = shadow_size
		sb.shadow_offset = shadow_offset
	return sb


static func _sb_empty(
		pad_l: float = 0.0,
		pad_t: float = 0.0,
		pad_r: float = 0.0,
		pad_b: float = 0.0
) -> StyleBoxEmpty:
	var sb := StyleBoxEmpty.new()
	sb.content_margin_left = pad_l
	sb.content_margin_top = pad_t
	sb.content_margin_right = pad_r
	sb.content_margin_bottom = pad_b
	return sb


static func _sb_line(
		color: Color,
		thickness: int = 1,
		vertical: bool = false,
		grow_b: float = 0.0,
		grow_e: float = 0.0
) -> StyleBoxLine:
	var sb := StyleBoxLine.new()
	sb.color = color
	sb.thickness = thickness
	sb.vertical = vertical
	sb.grow_begin = grow_b
	sb.grow_end = grow_e
	return sb


static func _sb_focus(
		ring: Color,
		radius: int = 7,
		expand: float = 1.0
) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.draw_center = false
	sb.border_color = ring
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(radius)
	sb.set_expand_margin_all(expand)
	sb.anti_aliasing = true
	sb.anti_aliasing_size = 1.0
	sb.corner_detail = 8
	return sb


static func build_theme(
		p: Dictionary,
		fonts: Dictionary
) -> Theme:
	var t := Theme.new()
	var v: String = p["variant"]

	var f_reg: Font = fonts["regular"]
	var f_med: Font = fonts["medium"]
	var f_semi: Font = fonts["semibold"]
	var f_bold: Font = fonts["bold"]
	var f_ita: Font = fonts["italic"]
	var f_bita: Font = fonts["bold_italic"]
	var f_mono: Font = fonts["mono"]

	t.default_font = f_reg
	t.default_font_size = 15

	var focus_ring := _sb_focus(p["accent_focus"], 7, 1.0)
	var focus_ring_sm := _sb_focus(p["accent_focus"], 5, 1.0)
	var empty_0 := _sb_empty()
	var empty_icon := _empty_icon()

	# ── Reusable styleboxes ──
	var btn_normal := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			7,
			12,
			7,
			12,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var btn_hover := _sb_flat(
			p["surface_hover"],
			p["border_hover"],
			1,
			7,
			12,
			7,
			12,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var btn_pressed := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			7,
			12,
			7,
			12,
			7
	)
	var btn_disabled := _sb_flat(
			p["surface_disabled"],
			p["border_disabled"],
			1,
			7,
			12,
			7,
			12,
			7
	)

	var flat_hover := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			6,
			8,
			5,
			8,
			5
	)
	var flat_pressed := _sb_flat(
			p["surface_pressed"],
			p["border_subtle"],
			1,
			6,
			8,
			5,
			8,
			5
	)
	var flat_empty := _sb_empty(8, 5, 8, 5)

	var input_normal := _sb_flat(
			p["surface_2"],
			p["border_default"],
			1,
			7,
			10,
			7,
			10,
			7
	)
	var input_focus := _sb_flat(
			p["surface_2"],
			p["accent"],
			2,
			7,
			10,
			7,
			10,
			7
	)
	var input_readonly := _sb_flat(
			p["surface_disabled"],
			p["border_subtle"],
			1,
			7,
			10,
			7,
			10,
			7
	)

	var panel_base := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			10,
			12,
			12,
			12,
			12
	)
	var panel_popup := _sb_flat(
			p["surface_overlay"],
			p["border_default"],
			1,
			8,
			8,
			8,
			8,
			8
	)

	# ── 1. Base & Layout Containers ──
	t.add_type("BaseButton")
	t.add_type("GraphElement")
	t.add_type("ScrollBar")
	t.add_type("Separator")
	t.add_type("Slider")

	for c_type in [
		"BoxContainer",
		"HBoxContainer",
		"VBoxContainer",
	]:
		t.set_constant("separation", c_type, 6)
	for f_type in [
		"FlowContainer",
		"HFlowContainer",
		"VFlowContainer",
		"GridContainer",
	]:
		t.set_constant("h_separation", f_type, 6)
		t.set_constant("v_separation", f_type, 6)
	t.set_constant("margin_left", "MarginContainer", 0)
	t.set_constant("margin_right", "MarginContainer", 0)
	t.set_constant("margin_top", "MarginContainer", 0)
	t.set_constant("margin_bottom", "MarginContainer", 0)

	# ── 2. Panel / PanelContainer / AcceptDialog / PopupDialog / PopupPanel ──
	t.set_stylebox("panel", "Panel", panel_base)
	t.set_stylebox("panel", "PanelContainer", panel_base)
	var dialog_panel := _sb_flat(
			p["surface_1"],
			p["border_default"],
			1,
			10,
			16,
			16,
			16,
			16,
			p["shadow"],
			14,
			Vector2(0, 6)
	)
	t.set_stylebox("panel", "AcceptDialog", dialog_panel)
	t.set_constant("buttons_separation", "AcceptDialog", 10)
	t.set_stylebox("panel", "PopupDialog", panel_popup)
	t.set_stylebox("panel", "PopupPanel", panel_popup)

	# ── 3. Button / FlatButton / FlatMenuButton / MenuButton / MenuBar / LinkButton ──
	t.set_stylebox("normal", "Button", btn_normal)
	t.set_stylebox("hover", "Button", btn_hover)
	t.set_stylebox("pressed", "Button", btn_pressed)
	t.set_stylebox("disabled", "Button", btn_disabled)
	t.set_stylebox("focus", "Button", focus_ring)
	t.set_color("font_color", "Button", p["text_primary"])
	t.set_color("font_hover_color", "Button", p["text_primary"])
	t.set_color("font_focus_color", "Button", p["text_primary"])
	t.set_color("font_pressed_color", "Button", p["accent"])
	t.set_color(
			"font_hover_pressed_color",
			"Button",
			p["accent_hover"]
	)
	t.set_color(
			"font_disabled_color",
			"Button",
			p["text_disabled"]
	)
	t.set_color(
			"font_outline_color",
			"Button",
			Color.TRANSPARENT
	)
	t.set_color(
			"icon_normal_color",
			"Button",
			p["text_secondary"]
	)
	t.set_color("icon_hover_color", "Button", p["text_primary"])
	t.set_color("icon_focus_color", "Button", p["text_primary"])
	t.set_color("icon_pressed_color", "Button", p["accent"])
	t.set_color(
			"icon_hover_pressed_color",
			"Button",
			p["accent_hover"]
	)
	t.set_color(
			"icon_disabled_color",
			"Button",
			p["text_disabled"]
	)
	t.set_constant("h_separation", "Button", 6)
	t.set_constant("align_to_largest_stylebox", "Button", 0)
	t.set_constant("icon_max_width", "Button", 0)
	t.set_constant("outline_size", "Button", 0)
	t.set_font("font", "Button", f_med)
	t.set_font_size("font_size", "Button", 15)

	t.set_type_variation("FlatButton", "Button")
	t.set_stylebox("normal", "FlatButton", flat_empty)
	t.set_stylebox("hover", "FlatButton", flat_hover)
	t.set_stylebox("pressed", "FlatButton", flat_pressed)
	t.set_stylebox("disabled", "FlatButton", flat_empty)

	t.set_type_variation("FlatMenuButton", "MenuButton")
	t.set_stylebox("normal", "FlatMenuButton", flat_empty)
	t.set_stylebox("hover", "FlatMenuButton", flat_hover)
	t.set_stylebox("pressed", "FlatMenuButton", flat_pressed)
	t.set_stylebox("disabled", "FlatMenuButton", flat_empty)

	for mb in ["MenuButton", "MenuBar"]:
		t.set_stylebox("normal", mb, flat_empty)
		t.set_stylebox("hover", mb, flat_hover)
		t.set_stylebox("pressed", mb, flat_pressed)
		t.set_stylebox("disabled", mb, flat_empty)
		if mb == "MenuButton":
			t.set_stylebox("focus", mb, focus_ring)
		else:
			t.set_color(
					"font_hover_pressed_color",
					mb,
					p["accent"]
			)
		t.set_color("font_color", mb, p["text_primary"])
		t.set_color("font_hover_color", mb, p["text_primary"])
		t.set_color("font_focus_color", mb, p["text_primary"])
		t.set_color("font_pressed_color", mb, p["accent"])
		t.set_color(
				"font_disabled_color",
				mb,
				p["text_disabled"]
		)
		t.set_color("font_outline_color", mb, Color.TRANSPARENT)
		t.set_constant("h_separation", mb, 6)
		t.set_constant("outline_size", mb, 0)
		t.set_font("font", mb, f_med)
		t.set_font_size("font_size", mb, 15)

	t.set_stylebox("focus", "LinkButton", focus_ring_sm)
	t.set_color("font_color", "LinkButton", p["accent"])
	t.set_color(
			"font_hover_color",
			"LinkButton",
			p["accent_hover"]
	)
	t.set_color(
			"font_focus_color",
			"LinkButton",
			p["accent_hover"]
	)
	t.set_color(
			"font_pressed_color",
			"LinkButton",
			p["accent_pressed"]
	)
	t.set_color(
			"font_outline_color",
			"LinkButton",
			Color.TRANSPARENT
	)
	t.set_constant("outline_size", "LinkButton", 0)
	t.set_constant("underline_spacing", "LinkButton", 2)
	t.set_font("font", "LinkButton", f_med)
	t.set_font_size("font_size", "LinkButton", 15)

	# ── 4. OptionButton (with mirrored RTL styleboxes!) ──
	var opt_normal := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			7,
			12,
			7,
			28,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var opt_normal_m := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			7,
			28,
			7,
			12,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var opt_hover := _sb_flat(
			p["surface_hover"],
			p["border_hover"],
			1,
			7,
			12,
			7,
			28,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var opt_hover_m := _sb_flat(
			p["surface_hover"],
			p["border_hover"],
			1,
			7,
			28,
			7,
			12,
			7,
			p["shadow_soft"],
			2,
			Vector2(0, 1)
	)
	var opt_pressed := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			7,
			12,
			7,
			28,
			7
	)
	var opt_pressed_m := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			7,
			28,
			7,
			12,
			7
	)
	var opt_disabled := _sb_flat(
			p["surface_disabled"],
			p["border_disabled"],
			1,
			7,
			12,
			7,
			28,
			7
	)
	var opt_disabled_m := _sb_flat(
			p["surface_disabled"],
			p["border_disabled"],
			1,
			7,
			28,
			7,
			12,
			7
	)
	t.set_stylebox("normal", "OptionButton", opt_normal)
	t.set_stylebox(
			"normal_mirrored",
			"OptionButton",
			opt_normal_m
	)
	t.set_stylebox("hover", "OptionButton", opt_hover)
	t.set_stylebox("hover_mirrored", "OptionButton", opt_hover_m)
	t.set_stylebox("pressed", "OptionButton", opt_pressed)
	t.set_stylebox(
			"pressed_mirrored",
			"OptionButton",
			opt_pressed_m
	)
	t.set_stylebox("disabled", "OptionButton", opt_disabled)
	t.set_stylebox(
			"disabled_mirrored",
			"OptionButton",
			opt_disabled_m
	)
	t.set_stylebox("focus", "OptionButton", focus_ring)
	t.set_icon(
			"arrow",
			"OptionButton",
			_icon(v, "arrow_down_12")
	)
	t.set_color("font_color", "OptionButton", p["text_primary"])
	t.set_color(
			"font_hover_color",
			"OptionButton",
			p["text_primary"]
	)
	t.set_color(
			"font_focus_color",
			"OptionButton",
			p["text_primary"]
	)
	t.set_color(
			"font_pressed_color",
			"OptionButton",
			p["accent"]
	)
	t.set_color(
			"font_hover_pressed_color",
			"OptionButton",
			p["accent_hover"]
	)
	t.set_color(
			"font_disabled_color",
			"OptionButton",
			p["text_disabled"]
	)
	t.set_color(
			"font_outline_color",
			"OptionButton",
			Color.TRANSPARENT
	)
	t.set_constant("arrow_margin", "OptionButton", 8)
	t.set_constant("h_separation", "OptionButton", 6)
	t.set_constant("modulate_arrow", "OptionButton", 0)
	t.set_constant("outline_size", "OptionButton", 0)
	t.set_font("font", "OptionButton", f_reg)
	t.set_font_size("font_size", "OptionButton", 15)

	# ── 5. CheckBox & CheckButton (with ALL mirrored toggle icons!) ──
	var chk_pad := _sb_empty(4, 4, 4, 4)
	var chk_hover := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			6,
			4,
			4,
			4,
			4
	)
	for cb in ["CheckBox", "CheckButton"]:
		t.set_stylebox("normal", cb, chk_pad)
		t.set_stylebox("hover", cb, chk_hover)
		t.set_stylebox("pressed", cb, chk_pad)
		t.set_stylebox("hover_pressed", cb, chk_hover)
		t.set_stylebox("disabled", cb, chk_pad)
		t.set_stylebox("focus", cb, focus_ring_sm)
		t.set_color("font_color", cb, p["text_primary"])
		t.set_color("font_hover_color", cb, p["text_primary"])
		t.set_color("font_focus_color", cb, p["text_primary"])
		t.set_color("font_pressed_color", cb, p["text_primary"])
		t.set_color(
				"font_hover_pressed_color",
				cb,
				p["text_primary"]
		)
		t.set_color(
				"font_disabled_color",
				cb,
				p["text_disabled"]
		)
		t.set_color("font_outline_color", cb, Color.TRANSPARENT)
		t.set_constant("check_v_offset", cb, 0)
		t.set_constant("h_separation", cb, 8)
		t.set_constant("outline_size", cb, 0)
		t.set_font("font", cb, f_reg)
		t.set_font_size("font_size", cb, 15)

	t.set_color(
			"checkbox_checked_color",
			"CheckBox",
			Color.WHITE
	)
	t.set_color(
			"checkbox_unchecked_color",
			"CheckBox",
			Color.WHITE
	)
	t.set_icon(
			"checked",
			"CheckBox",
			_icon(v, "checkbox_checked")
	)
	t.set_icon(
			"checked_disabled",
			"CheckBox",
			_icon(v, "checkbox_checked_disabled")
	)
	t.set_icon(
			"unchecked",
			"CheckBox",
			_icon(v, "checkbox_unchecked")
	)
	t.set_icon(
			"unchecked_disabled",
			"CheckBox",
			_icon(v, "checkbox_unchecked_disabled")
	)
	t.set_icon(
			"radio_checked",
			"CheckBox",
			_icon(v, "radio_checked")
	)
	t.set_icon(
			"radio_checked_disabled",
			"CheckBox",
			_icon(v, "radio_checked_disabled")
	)
	t.set_icon(
			"radio_unchecked",
			"CheckBox",
			_icon(v, "radio_unchecked")
	)
	t.set_icon(
			"radio_unchecked_disabled",
			"CheckBox",
			_icon(v, "radio_unchecked_disabled")
	)

	t.set_color(
			"button_checked_color",
			"CheckButton",
			Color.WHITE
	)
	t.set_color(
			"button_unchecked_color",
			"CheckButton",
			Color.WHITE
	)
	t.set_icon("checked", "CheckButton", _icon(v, "toggle_on"))
	t.set_icon(
			"checked_mirrored",
			"CheckButton",
			_icon(v, "toggle_on_mirrored")
	)
	t.set_icon(
			"checked_disabled",
			"CheckButton",
			_icon(v, "toggle_on_disabled")
	)
	t.set_icon(
			"checked_disabled_mirrored",
			"CheckButton",
			_icon(v, "toggle_on_disabled_mirrored")
	)
	t.set_icon(
			"unchecked",
			"CheckButton",
			_icon(v, "toggle_off")
	)
	t.set_icon(
			"unchecked_mirrored",
			"CheckButton",
			_icon(v, "toggle_off_mirrored")
	)
	t.set_icon(
			"unchecked_disabled",
			"CheckButton",
			_icon(v, "toggle_off_disabled")
	)
	t.set_icon(
			"unchecked_disabled_mirrored",
			"CheckButton",
			_icon(v, "toggle_off_disabled_mirrored")
	)

	# ── 6. Label / HeaderLarge / HeaderMedium / HeaderSmall / RichTextLabel ──
	t.set_stylebox("normal", "Label", empty_0)
	t.set_stylebox("focus", "Label", focus_ring_sm)
	t.set_color("font_color", "Label", p["text_primary"])
	t.set_color("font_outline_color", "Label", Color.TRANSPARENT)
	t.set_color("font_shadow_color", "Label", Color.TRANSPARENT)
	t.set_constant("line_spacing", "Label", 3)
	t.set_constant("outline_size", "Label", 0)
	t.set_constant("shadow_offset_x", "Label", 0)
	t.set_constant("shadow_offset_y", "Label", 1)
	t.set_constant("shadow_outline_size", "Label", 0)
	t.set_font("font", "Label", f_reg)
	t.set_font_size("font_size", "Label", 15)

	t.set_type_variation("HeaderLarge", "Label")
	t.set_font("font", "HeaderLarge", f_bold)
	t.set_font_size("font_size", "HeaderLarge", 26)
	t.set_type_variation("HeaderMedium", "Label")
	t.set_font("font", "HeaderMedium", f_semi)
	t.set_font_size("font_size", "HeaderMedium", 20)
	t.set_type_variation("HeaderSmall", "Label")
	t.set_font("font", "HeaderSmall", f_semi)
	t.set_font_size("font_size", "HeaderSmall", 16)

	t.set_stylebox("normal", "RichTextLabel", empty_0)
	t.set_stylebox("focus", "RichTextLabel", focus_ring_sm)
	t.set_icon(
			"horizontal_rule",
			"RichTextLabel",
			_icon(v, "horizontal_rule")
	)
	t.set_color(
			"default_color",
			"RichTextLabel",
			p["text_primary"]
	)
	t.set_color(
			"font_selected_color",
			"RichTextLabel",
			p["text_primary"]
	)
	t.set_color(
			"selection_color",
			"RichTextLabel",
			p["selection"]
	)
	t.set_color(
			"font_outline_color",
			"RichTextLabel",
			Color.TRANSPARENT
	)
	t.set_color(
			"font_shadow_color",
			"RichTextLabel",
			Color.TRANSPARENT
	)
	t.set_color(
			"table_border",
			"RichTextLabel",
			p["border_subtle"]
	)
	t.set_color(
			"table_odd_row_bg",
			"RichTextLabel",
			p["table_odd"]
	)
	t.set_color(
			"table_even_row_bg",
			"RichTextLabel",
			p["table_even"]
	)
	t.set_constant("line_separation", "RichTextLabel", 2)
	t.set_constant("paragraph_separation", "RichTextLabel", 4)
	t.set_constant("outline_size", "RichTextLabel", 0)
	t.set_constant("shadow_offset_x", "RichTextLabel", 0)
	t.set_constant("shadow_offset_y", "RichTextLabel", 1)
	t.set_constant("shadow_outline_size", "RichTextLabel", 0)
	t.set_constant("strikethrough_alpha", "RichTextLabel", 55)
	t.set_constant("underline_alpha", "RichTextLabel", 55)
	t.set_constant("table_h_separation", "RichTextLabel", 8)
	t.set_constant("table_v_separation", "RichTextLabel", 5)
	t.set_constant(
			"text_highlight_h_padding",
			"RichTextLabel",
			4
	)
	t.set_constant(
			"text_highlight_v_padding",
			"RichTextLabel",
			2
	)
	t.set_font("normal_font", "RichTextLabel", f_reg)
	t.set_font("bold_font", "RichTextLabel", f_bold)
	t.set_font("italics_font", "RichTextLabel", f_ita)
	t.set_font("bold_italics_font", "RichTextLabel", f_bita)
	t.set_font("mono_font", "RichTextLabel", f_mono)
	t.set_font_size("normal_font_size", "RichTextLabel", 15)
	t.set_font_size("bold_font_size", "RichTextLabel", 15)
	t.set_font_size("italics_font_size", "RichTextLabel", 15)
	t.set_font_size(
			"bold_italics_font_size",
			"RichTextLabel",
			15
	)
	t.set_font_size("mono_font_size", "RichTextLabel", 14)

	# ── 7. LineEdit / TextEdit / CodeEdit / SpinBox ──
	t.set_stylebox("normal", "LineEdit", input_normal)
	t.set_stylebox("focus", "LineEdit", input_focus)
	t.set_stylebox("read_only", "LineEdit", input_readonly)
	t.set_icon("clear", "LineEdit", _icon(v, "clear"))
	t.set_color("font_color", "LineEdit", p["text_primary"])
	t.set_color(
			"font_uneditable_color",
			"LineEdit",
			p["text_muted"]
	)
	t.set_color(
			"font_selected_color",
			"LineEdit",
			p["text_primary"]
	)
	t.set_color(
			"font_placeholder_color",
			"LineEdit",
			p["text_muted"]
	)
	t.set_color(
			"font_outline_color",
			"LineEdit",
			Color.TRANSPARENT
	)
	t.set_color("caret_color", "LineEdit", p["accent"])
	t.set_color("selection_color", "LineEdit", p["selection"])
	t.set_color(
			"clear_button_color",
			"LineEdit",
			p["text_muted"]
	)
	t.set_color(
			"clear_button_color_pressed",
			"LineEdit",
			p["text_primary"]
	)
	t.set_constant("caret_width", "LineEdit", 2)
	t.set_constant("minimum_character_width", "LineEdit", 4)
	t.set_constant("outline_size", "LineEdit", 0)
	t.set_font("font", "LineEdit", f_reg)
	t.set_font_size("font_size", "LineEdit", 15)

	for te in ["TextEdit", "CodeEdit"]:
		t.set_stylebox("normal", te, input_normal)
		t.set_stylebox("focus", te, input_focus)
		t.set_stylebox("read_only", te, input_readonly)
		t.set_icon("space", te, _icon(v, "space"))
		t.set_icon("tab", te, _icon(v, "tab"))
		t.set_color("background_color", te, Color.TRANSPARENT)
		t.set_color("font_color", te, p["text_primary"])
		t.set_color("font_readonly_color", te, p["text_muted"])
		t.set_color("font_selected_color", te, p["text_primary"])
		t.set_color(
				"font_placeholder_color",
				te,
				p["text_muted"]
		)
		t.set_color("font_outline_color", te, Color.TRANSPARENT)
		t.set_color("caret_color", te, p["accent"])
		t.set_color("caret_background_color", te, p["surface_1"])
		t.set_color("selection_color", te, p["selection"])
		t.set_color("current_line_color", te, p["current_line"])
		t.set_color("word_highlighted_color", te, p["word_hl"])
		t.set_color("search_result_color", te, p["search_hl"])
		t.set_color(
				"search_result_border_color",
				te,
				p["search_border"]
		)
		t.set_constant("line_spacing", te, 4)
		t.set_constant("outline_size", te, 0)

	t.set_constant("caret_width", "TextEdit", 2)
	t.set_constant("wrap_offset", "TextEdit", 10)
	t.set_font("font", "TextEdit", f_reg)
	t.set_font_size("font_size", "TextEdit", 15)

	t.set_stylebox("completion", "CodeEdit", panel_popup)
	t.set_icon("bookmark", "CodeEdit", _icon(v, "bookmark"))
	t.set_icon("breakpoint", "CodeEdit", _icon(v, "breakpoint"))
	t.set_icon(
			"executing_line",
			"CodeEdit",
			_icon(v, "executing_line")
	)
	t.set_icon("can_fold", "CodeEdit", _icon(v, "can_fold"))
	t.set_icon("folded", "CodeEdit", _icon(v, "folded"))
	t.set_icon(
			"can_fold_code_region",
			"CodeEdit",
			_icon(v, "can_fold_region")
	)
	t.set_icon(
			"folded_code_region",
			"CodeEdit",
			_icon(v, "folded_region")
	)
	t.set_icon(
			"folded_eol_icon",
			"CodeEdit",
			_icon(v, "folded_eol")
	)
	t.set_icon(
			"completion_color_bg",
			"CodeEdit",
			_icon(v, "checker_bg")
	)
	t.set_color("bookmark_color", "CodeEdit", p["info"])
	t.set_color("breakpoint_color", "CodeEdit", p["danger"])
	t.set_color("executing_line_color", "CodeEdit", p["success"])
	t.set_color("brace_mismatch_color", "CodeEdit", p["danger"])
	t.set_color(
			"code_folding_color",
			"CodeEdit",
			p["text_muted"]
	)
	t.set_color(
			"folded_code_region_color",
			"CodeEdit",
			p["accent_subtle"]
	)
	t.set_color("line_number_color", "CodeEdit", p["text_muted"])
	t.set_color(
			"line_length_guideline_color",
			"CodeEdit",
			p["border_subtle"]
	)
	t.set_color(
			"completion_background_color",
			"CodeEdit",
			p["surface_overlay"]
	)
	t.set_color(
			"completion_selected_color",
			"CodeEdit",
			p["accent_subtle"]
	)
	t.set_color(
			"completion_existing_color",
			"CodeEdit",
			p["accent_subtle_hover"]
	)
	t.set_color(
			"completion_scroll_color",
			"CodeEdit",
			p["border_default"]
	)
	t.set_color(
			"completion_scroll_hovered_color",
			"CodeEdit",
			p["border_hover"]
	)
	t.set_constant("completion_lines", "CodeEdit", 8)
	t.set_constant("completion_max_width", "CodeEdit", 50)
	t.set_constant("completion_scroll_width", "CodeEdit", 6)
	t.set_font("font", "CodeEdit", f_mono)
	t.set_font_size("font_size", "CodeEdit", 14)

	var spin_btn_hover := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			4,
			0,
			0,
			0,
			0
	)
	var spin_btn_press := _sb_flat(
			p["surface_pressed"],
			Color.TRANSPARENT,
			0,
			4,
			0,
			0,
			0,
			0
	)
	t.set_stylebox("up_background", "SpinBox", empty_0)
	t.set_stylebox("up_background_disabled", "SpinBox", empty_0)
	t.set_stylebox(
			"up_background_hovered",
			"SpinBox",
			spin_btn_hover
	)
	t.set_stylebox(
			"up_background_pressed",
			"SpinBox",
			spin_btn_press
	)
	t.set_stylebox("down_background", "SpinBox", empty_0)
	t.set_stylebox(
			"down_background_disabled",
			"SpinBox",
			empty_0
	)
	t.set_stylebox(
			"down_background_hovered",
			"SpinBox",
			spin_btn_hover
	)
	t.set_stylebox(
			"down_background_pressed",
			"SpinBox",
			spin_btn_press
	)
	t.set_stylebox(
			"field_and_buttons_separator",
			"SpinBox",
			empty_0
	)
	t.set_stylebox(
			"up_down_buttons_separator",
			"SpinBox",
			empty_0
	)
	var spin_up_ic := _icon(v, "spin_up")
	var spin_dn_ic := _icon(v, "spin_down")
	for st in ["up", "up_hover", "up_pressed", "up_disabled"]:
		t.set_icon(st, "SpinBox", spin_up_ic)
	for st in [
		"down",
		"down_hover",
		"down_pressed",
		"down_disabled",
	]:
		t.set_icon(st, "SpinBox", spin_dn_ic)
	t.set_icon("updown", "SpinBox", empty_icon)
	t.set_color(
			"up_icon_modulate",
			"SpinBox",
			p["text_secondary"]
	)
	t.set_color(
			"up_hover_icon_modulate",
			"SpinBox",
			p["text_primary"]
	)
	t.set_color(
			"up_pressed_icon_modulate",
			"SpinBox",
			p["accent"]
	)
	t.set_color(
			"up_disabled_icon_modulate",
			"SpinBox",
			p["text_disabled"]
	)
	t.set_color(
			"down_icon_modulate",
			"SpinBox",
			p["text_secondary"]
	)
	t.set_color(
			"down_hover_icon_modulate",
			"SpinBox",
			p["text_primary"]
	)
	t.set_color(
			"down_pressed_icon_modulate",
			"SpinBox",
			p["accent"]
	)
	t.set_color(
			"down_disabled_icon_modulate",
			"SpinBox",
			p["text_disabled"]
	)
	t.set_constant("buttons_vertical_separation", "SpinBox", 0)
	t.set_constant("buttons_width", "SpinBox", 18)
	t.set_constant("field_and_buttons_separation", "SpinBox", 4)
	t.set_constant(
			"set_min_buttons_width_from_icons",
			"SpinBox",
			1
	)

	# ── 8. ProgressBar & Sliders ──
	var pb_bg := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			999,
			2,
			2,
			2,
			2
	)
	var pb_fill := _sb_flat(
			p["accent"],
			Color.TRANSPARENT,
			0,
			999,
			2,
			2,
			2,
			2
	)
	t.set_stylebox("background", "ProgressBar", pb_bg)
	t.set_stylebox("fill", "ProgressBar", pb_fill)
	t.set_color("font_color", "ProgressBar", p["text_on_accent"])
	t.set_color(
			"font_outline_color",
			"ProgressBar",
			Color(0, 0, 0, 0.35)
	)
	t.set_constant("outline_size", "ProgressBar", 0)
	t.set_font("font", "ProgressBar", f_semi)
	t.set_font_size("font_size", "ProgressBar", 13)

	var h_track := _sb_flat(
			p["border_default"],
			Color.TRANSPARENT,
			0,
			999,
			0,
			3,
			0,
			3
	)
	var h_fill := _sb_flat(
			p["accent"],
			Color.TRANSPARENT,
			0,
			999,
			0,
			3,
			0,
			3
	)
	var h_fill_hl := _sb_flat(
			p["accent_hover"],
			Color.TRANSPARENT,
			0,
			999,
			0,
			3,
			0,
			3
	)
	t.set_stylebox("slider", "HSlider", h_track)
	t.set_stylebox("grabber_area", "HSlider", h_fill)
	t.set_stylebox(
			"grabber_area_highlight",
			"HSlider",
			h_fill_hl
	)
	t.set_icon("grabber", "HSlider", _icon(v, "slider_grabber"))
	t.set_icon(
			"grabber_highlight",
			"HSlider",
			_icon(v, "slider_grabber_highlight")
	)
	t.set_icon(
			"grabber_disabled",
			"HSlider",
			_icon(v, "slider_grabber_disabled")
	)
	t.set_icon("tick", "HSlider", _icon(v, "slider_tick_h"))
	t.set_constant("center_grabber", "HSlider", 0)
	t.set_constant("grabber_offset", "HSlider", 0)
	t.set_constant("tick_offset", "HSlider", 0)

	var v_track := _sb_flat(
			p["border_default"],
			Color.TRANSPARENT,
			0,
			999,
			3,
			0,
			3,
			0
	)
	var v_fill := _sb_flat(
			p["accent"],
			Color.TRANSPARENT,
			0,
			999,
			3,
			0,
			3,
			0
	)
	var v_fill_hl := _sb_flat(
			p["accent_hover"],
			Color.TRANSPARENT,
			0,
			999,
			3,
			0,
			3,
			0
	)
	t.set_stylebox("slider", "VSlider", v_track)
	t.set_stylebox("grabber_area", "VSlider", v_fill)
	t.set_stylebox(
			"grabber_area_highlight",
			"VSlider",
			v_fill_hl
	)
	t.set_icon("grabber", "VSlider", _icon(v, "slider_grabber"))
	t.set_icon(
			"grabber_highlight",
			"VSlider",
			_icon(v, "slider_grabber_highlight")
	)
	t.set_icon(
			"grabber_disabled",
			"VSlider",
			_icon(v, "slider_grabber_disabled")
	)
	t.set_icon("tick", "VSlider", _icon(v, "slider_tick_v"))
	t.set_constant("center_grabber", "VSlider", 0)
	t.set_constant("grabber_offset", "VSlider", 0)
	t.set_constant("tick_offset", "VSlider", 0)

	# ── 9. ScrollBars & ScrollContainer ──
	var sb_track_h := _sb_flat(
			Color.TRANSPARENT,
			Color.TRANSPARENT,
			0,
			999,
			0,
			3,
			0,
			3
	)
	var sb_track_v := _sb_flat(
			Color.TRANSPARENT,
			Color.TRANSPARENT,
			0,
			999,
			3,
			0,
			3,
			0
	)
	var sb_grab := _sb_flat(
			p["border_default"],
			Color.TRANSPARENT,
			0,
			999,
			4,
			4,
			4,
			4
	)
	var sb_grab_hl := _sb_flat(
			p["border_hover"],
			Color.TRANSPARENT,
			0,
			999,
			4,
			4,
			4,
			4
	)
	var sb_grab_pr := _sb_flat(
			p["accent"],
			Color.TRANSPARENT,
			0,
			999,
			4,
			4,
			4,
			4
	)
	for pair in [
		["HScrollBar", sb_track_h],
		["VScrollBar", sb_track_v],
	]:
		var stype: String = pair[0]
		t.set_stylebox("scroll", stype, pair[1])
		t.set_stylebox("scroll_focus", stype, focus_ring_sm)
		t.set_stylebox("grabber", stype, sb_grab)
		t.set_stylebox("grabber_highlight", stype, sb_grab_hl)
		t.set_stylebox("grabber_pressed", stype, sb_grab_pr)
		for ic_n in [
			"decrement",
			"decrement_highlight",
			"decrement_pressed",
			"increment",
			"increment_highlight",
			"increment_pressed",
		]:
			t.set_icon(ic_n, stype, empty_icon)

	t.set_stylebox("panel", "ScrollContainer", empty_0)
	t.set_stylebox("focus", "ScrollContainer", focus_ring_sm)
	t.set_icon(
			"scroll_hint_horizontal",
			"ScrollContainer",
			_icon(v, "scroll_hint_h")
	)
	t.set_icon(
			"scroll_hint_vertical",
			"ScrollContainer",
			_icon(v, "scroll_hint_v")
	)
	t.set_color(
			"scroll_hint_horizontal_color",
			"ScrollContainer",
			p["shadow"]
	)
	t.set_color(
			"scroll_hint_vertical_color",
			"ScrollContainer",
			p["shadow"]
	)
	t.set_constant(
			"scrollbar_margin_left",
			"ScrollContainer",
			-1
	)
	t.set_constant("scrollbar_margin_top", "ScrollContainer", -1)
	t.set_constant(
			"scrollbar_margin_right",
			"ScrollContainer",
			-1
	)
	t.set_constant(
			"scrollbar_margin_bottom",
			"ScrollContainer",
			-1
	)

	# ── 10. Separators & SplitContainers ──
	t.set_stylebox(
			"separator",
			"HSeparator",
			_sb_line(p["border_subtle"], 1, false)
	)
	t.set_constant("separation", "HSeparator", 8)
	t.set_stylebox(
			"separator",
			"VSeparator",
			_sb_line(p["border_subtle"], 1, true)
	)
	t.set_constant("separation", "VSeparator", 8)

	t.set_stylebox(
			"split_bar_background",
			"SplitContainer",
			empty_0
	)
	t.set_icon(
			"h_grabber",
			"SplitContainer",
			_icon(v, "h_grabber")
	)
	t.set_icon(
			"v_grabber",
			"SplitContainer",
			_icon(v, "v_grabber")
	)
	t.set_icon(
			"h_touch_dragger",
			"SplitContainer",
			_icon(v, "h_touch_dragger")
	)
	t.set_icon(
			"v_touch_dragger",
			"SplitContainer",
			_icon(v, "v_touch_dragger")
	)
	t.set_color(
			"touch_dragger_color",
			"SplitContainer",
			p["border_default"]
	)
	t.set_color(
			"touch_dragger_hover_color",
			"SplitContainer",
			p["border_hover"]
	)
	t.set_color(
			"touch_dragger_pressed_color",
			"SplitContainer",
			p["accent"]
	)
	t.set_constant("autohide", "SplitContainer", 1)
	t.set_constant("minimum_grab_thickness", "SplitContainer", 6)
	t.set_constant("separation", "SplitContainer", 10)

	t.set_stylebox(
			"split_bar_background",
			"HSplitContainer",
			empty_0
	)
	t.set_icon(
			"grabber",
			"HSplitContainer",
			_icon(v, "h_grabber")
	)
	t.set_icon(
			"touch_dragger",
			"HSplitContainer",
			_icon(v, "h_touch_dragger")
	)
	t.set_constant("autohide", "HSplitContainer", 1)
	t.set_constant(
			"minimum_grab_thickness",
			"HSplitContainer",
			6
	)
	t.set_constant("separation", "HSplitContainer", 10)

	t.set_stylebox(
			"split_bar_background",
			"VSplitContainer",
			empty_0
	)
	t.set_icon(
			"grabber",
			"VSplitContainer",
			_icon(v, "v_grabber")
	)
	t.set_icon(
			"touch_dragger",
			"VSplitContainer",
			_icon(v, "v_touch_dragger")
	)
	t.set_constant("autohide", "VSplitContainer", 1)
	t.set_constant(
			"minimum_grab_thickness",
			"VSplitContainer",
			6
	)
	t.set_constant("separation", "VSplitContainer", 10)

	# ── 11. TabBar & TabContainer ──
	var tab_sel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			0,
			14,
			8,
			14,
			8
	)
	tab_sel.corner_radius_top_left = 7
	tab_sel.corner_radius_top_right = 7
	tab_sel.border_width_top = 2
	tab_sel.border_color = p["accent"]
	tab_sel.border_width_bottom = 0
	var tab_unsel := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			0,
			14,
			8,
			14,
			8
	)
	tab_unsel.corner_radius_top_left = 7
	tab_unsel.corner_radius_top_right = 7
	tab_unsel.border_width_bottom = 0
	var tab_hov := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			0,
			14,
			8,
			14,
			8
	)
	tab_hov.corner_radius_top_left = 7
	tab_hov.corner_radius_top_right = 7
	tab_hov.border_width_bottom = 0
	var tab_dis := _sb_flat(
			p["surface_disabled"],
			p["border_disabled"],
			1,
			0,
			14,
			8,
			14,
			8
	)
	tab_dis.corner_radius_top_left = 7
	tab_dis.corner_radius_top_right = 7
	tab_dis.border_width_bottom = 0

	for tt in ["TabBar", "TabContainer"]:
		t.set_stylebox("tab_selected", tt, tab_sel)
		t.set_stylebox("tab_unselected", tt, tab_unsel)
		t.set_stylebox("tab_hovered", tt, tab_hov)
		t.set_stylebox("tab_disabled", tt, tab_dis)
		t.set_stylebox("tab_focus", tt, focus_ring_sm)
		t.set_icon("decrement", tt, _icon(v, "arrow_left_16"))
		t.set_icon(
				"decrement_highlight",
				tt,
				_icon(v, "arrow_left_hl_16")
		)
		t.set_icon("increment", tt, _icon(v, "arrow_right_16"))
		t.set_icon(
				"increment_highlight",
				tt,
				_icon(v, "arrow_right_hl_16")
		)
		t.set_icon("drop_mark", tt, _icon(v, "drop_mark"))
		t.set_color("drop_mark_color", tt, p["accent"])
		t.set_color("font_selected_color", tt, p["text_primary"])
		t.set_color("font_hovered_color", tt, p["text_primary"])
		t.set_color(
				"font_unselected_color",
				tt,
				p["text_secondary"]
		)
		t.set_color(
				"font_disabled_color",
				tt,
				p["text_disabled"]
		)
		t.set_color("font_outline_color", tt, Color.TRANSPARENT)
		t.set_color("icon_selected_color", tt, p["accent"])
		t.set_color("icon_hovered_color", tt, p["text_primary"])
		t.set_color("icon_unselected_color", tt, p["text_muted"])
		t.set_color(
				"icon_disabled_color",
				tt,
				p["text_disabled"]
		)
		t.set_constant("icon_max_width", tt, 0)
		t.set_constant("outline_size", tt, 0)
		t.set_font("font", tt, f_med)
		t.set_font_size("font_size", tt, 16)

	t.set_stylebox("button_highlight", "TabBar", flat_hover)
	t.set_stylebox("button_pressed", "TabBar", flat_pressed)
	t.set_icon("close", "TabBar", _icon(v, "close"))
	t.set_constant("h_separation", "TabBar", 6)
	t.set_constant("hover_switch_wait_msec", "TabBar", 500)

	var tab_panel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			8,
			12,
			12,
			12,
			12
	)
	tab_panel.corner_radius_top_left = 0
	t.set_stylebox("panel", "TabContainer", tab_panel)
	t.set_stylebox("tabbar_background", "TabContainer", empty_0)
	t.set_icon("menu", "TabContainer", _icon(v, "menu"))
	t.set_icon(
			"menu_highlight",
			"TabContainer",
			_icon(v, "menu_hl")
	)
	t.set_constant("icon_separation", "TabContainer", 6)
	t.set_constant("side_margin", "TabContainer", 6)

	# ── 12. PopupMenu (with submenu_mirrored!) ──
	var pm_hover := _sb_flat(
			p["accent_subtle"],
			Color.TRANSPARENT,
			0,
			6,
			8,
			5,
			8,
			5
	)
	var pm_sep := _sb_line(
			p["border_subtle"],
			1,
			false,
			-4.0,
			-4.0
	)
	t.set_stylebox("panel", "PopupMenu", panel_popup)
	t.set_stylebox("hover", "PopupMenu", pm_hover)
	t.set_stylebox("separator", "PopupMenu", pm_sep)
	t.set_stylebox("labeled_separator_left", "PopupMenu", pm_sep)
	t.set_stylebox(
			"labeled_separator_right",
			"PopupMenu",
			pm_sep
	)
	t.set_icon(
			"checked",
			"PopupMenu",
			_icon(v, "checkbox_checked")
	)
	t.set_icon(
			"checked_disabled",
			"PopupMenu",
			_icon(v, "checkbox_checked_disabled")
	)
	t.set_icon(
			"unchecked",
			"PopupMenu",
			_icon(v, "checkbox_unchecked")
	)
	t.set_icon(
			"unchecked_disabled",
			"PopupMenu",
			_icon(v, "checkbox_unchecked_disabled")
	)
	t.set_icon(
			"indeterminate",
			"PopupMenu",
			_icon(v, "checkbox_indeterminate")
	)
	t.set_icon(
			"indeterminate_disabled",
			"PopupMenu",
			_icon(v, "checkbox_indeterminate_disabled")
	)
	t.set_icon(
			"radio_checked",
			"PopupMenu",
			_icon(v, "radio_checked")
	)
	t.set_icon(
			"radio_checked_disabled",
			"PopupMenu",
			_icon(v, "radio_checked_disabled")
	)
	t.set_icon(
			"radio_unchecked",
			"PopupMenu",
			_icon(v, "radio_unchecked")
	)
	t.set_icon(
			"radio_unchecked_disabled",
			"PopupMenu",
			_icon(v, "radio_unchecked_disabled")
	)
	t.set_icon("search", "PopupMenu", _icon(v, "search"))
	t.set_icon("submenu", "PopupMenu", _icon(v, "submenu_right"))
	t.set_icon(
			"submenu_mirrored",
			"PopupMenu",
			_icon(v, "submenu_left")
	)
	t.set_color("font_color", "PopupMenu", p["text_primary"])
	t.set_color(
			"font_hover_color",
			"PopupMenu",
			p["text_primary"]
	)
	t.set_color(
			"font_disabled_color",
			"PopupMenu",
			p["text_disabled"]
	)
	t.set_color(
			"font_accelerator_color",
			"PopupMenu",
			p["text_muted"]
	)
	t.set_color(
			"font_separator_color",
			"PopupMenu",
			p["text_muted"]
	)
	t.set_color(
			"font_outline_color",
			"PopupMenu",
			Color.TRANSPARENT
	)
	t.set_color(
			"font_separator_outline_color",
			"PopupMenu",
			Color.TRANSPARENT
	)
	t.set_constant("gutter_compact", "PopupMenu", 1)
	t.set_constant("h_separation", "PopupMenu", 8)
	t.set_constant("v_separation", "PopupMenu", 6)
	t.set_constant("icon_max_width", "PopupMenu", 0)
	t.set_constant("indent", "PopupMenu", 12)
	t.set_constant("item_start_padding", "PopupMenu", 4)
	t.set_constant("item_end_padding", "PopupMenu", 4)
	t.set_constant("outline_size", "PopupMenu", 0)
	t.set_constant("separator_outline_size", "PopupMenu", 0)
	t.set_constant("search_bar_separation", "PopupMenu", 6)
	t.set_font("font", "PopupMenu", f_reg)
	t.set_font("font_separator", "PopupMenu", f_semi)
	t.set_font_size("font_size", "PopupMenu", 14)
	t.set_font_size("font_separator_size", "PopupMenu", 12)

	# ── 13. ItemList & Tree (with arrow_collapsed_mirrored!) ──
	var list_panel := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			8,
			6,
			6,
			6,
			6
	)
	var item_hov := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			5,
			6,
			4,
			6,
			4
	)
	var item_hov_dim := _sb_flat(
			p["surface_hover"] * Color(1, 1, 1, 0.5),
			Color.TRANSPARENT,
			0,
			5,
			6,
			4,
			6,
			4
	)
	var item_sel := _sb_flat(
			p["accent_subtle"],
			Color.TRANSPARENT,
			0,
			5,
			6,
			4,
			6,
			4
	)
	var item_sel_foc := _sb_flat(
			p["accent_subtle_hover"],
			p["accent"],
			1,
			5,
			6,
			4,
			6,
			4
	)
	var item_hov_sel := _sb_flat(
			p["accent_subtle_hover"],
			Color.TRANSPARENT,
			0,
			5,
			6,
			4,
			6,
			4
	)
	var item_cursor := _sb_focus(p["accent_focus"], 5, 0.0)
	var item_cursor_unfoc := _sb_focus(p["border_hover"], 5, 0.0)

	t.set_stylebox("panel", "ItemList", list_panel)
	t.set_stylebox("focus", "ItemList", focus_ring)
	t.set_stylebox("hovered", "ItemList", item_hov)
	t.set_stylebox("selected", "ItemList", item_sel)
	t.set_stylebox("selected_focus", "ItemList", item_sel_foc)
	t.set_stylebox("hovered_selected", "ItemList", item_hov_sel)
	t.set_stylebox(
			"hovered_selected_focus",
			"ItemList",
			item_sel_foc
	)
	t.set_stylebox("disabled", "ItemList", empty_0)
	t.set_stylebox("disabled_hovered", "ItemList", item_hov_dim)
	t.set_stylebox("cursor", "ItemList", item_cursor)
	t.set_stylebox(
			"cursor_unfocused",
			"ItemList",
			item_cursor_unfoc
	)
	t.set_icon(
			"scroll_hint",
			"ItemList",
			_icon(v, "scroll_hint_v")
	)
	t.set_color("font_color", "ItemList", p["text_primary"])
	t.set_color(
			"font_hovered_color",
			"ItemList",
			p["text_primary"]
	)
	t.set_color(
			"font_selected_color",
			"ItemList",
			p["text_primary"]
	)
	t.set_color(
			"font_hovered_selected_color",
			"ItemList",
			p["text_primary"]
	)
	t.set_color(
			"font_disabled_color",
			"ItemList",
			p["text_disabled"]
	)
	t.set_color(
			"font_disabled_hovered_color",
			"ItemList",
			p["text_disabled"]
	)
	t.set_color(
			"font_outline_color",
			"ItemList",
			Color.TRANSPARENT
	)
	t.set_color("guide_color", "ItemList", p["guide"])
	t.set_color("scroll_hint_color", "ItemList", p["shadow"])
	t.set_constant("h_separation", "ItemList", 6)
	t.set_constant("v_separation", "ItemList", 5)
	t.set_constant("icon_margin", "ItemList", 6)
	t.set_constant("line_separation", "ItemList", 2)
	t.set_constant("outline_size", "ItemList", 0)
	t.set_constant("scrollbar_h_separation", "ItemList", 4)
	t.set_constant("scrollbar_margin_left", "ItemList", -1)
	t.set_constant("scrollbar_margin_top", "ItemList", -1)
	t.set_constant("scrollbar_margin_right", "ItemList", -1)
	t.set_constant("scrollbar_margin_bottom", "ItemList", -1)
	t.set_font("font", "ItemList", f_reg)
	t.set_font_size("font_size", "ItemList", 16)

	var tree_title_norm := _sb_flat(
			p["surface_3"],
			p["border_subtle"],
			1,
			4,
			8,
			5,
			8,
			5
	)
	var tree_title_hov := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			4,
			8,
			5,
			8,
			5
	)
	var tree_title_pr := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			4,
			8,
			5,
			8,
			5
	)
	t.set_stylebox("panel", "Tree", list_panel)
	t.set_stylebox("focus", "Tree", focus_ring)
	t.set_stylebox("hovered", "Tree", item_hov)
	t.set_stylebox("hovered_dimmed", "Tree", item_hov_dim)
	t.set_stylebox("selected", "Tree", item_sel)
	t.set_stylebox("selected_focus", "Tree", item_sel_foc)
	t.set_stylebox("hovered_selected", "Tree", item_hov_sel)
	t.set_stylebox(
			"hovered_selected_focus",
			"Tree",
			item_sel_foc
	)
	t.set_stylebox("cursor", "Tree", item_cursor)
	t.set_stylebox("cursor_unfocused", "Tree", item_cursor_unfoc)
	t.set_stylebox("button_hover", "Tree", flat_hover)
	t.set_stylebox("button_pressed", "Tree", flat_pressed)
	t.set_stylebox("custom_button", "Tree", btn_normal)
	t.set_stylebox("custom_button_hover", "Tree", btn_hover)
	t.set_stylebox("custom_button_pressed", "Tree", btn_pressed)
	t.set_stylebox(
			"title_button_normal",
			"Tree",
			tree_title_norm
	)
	t.set_stylebox("title_button_hover", "Tree", tree_title_hov)
	t.set_stylebox("title_button_pressed", "Tree", tree_title_pr)
	t.set_icon("arrow", "Tree", _icon(v, "arrow_down_16"))
	t.set_icon(
			"arrow_collapsed",
			"Tree",
			_icon(v, "arrow_right_16")
	)
	t.set_icon(
			"arrow_collapsed_mirrored",
			"Tree",
			_icon(v, "arrow_left_16")
	)
	t.set_icon("checked", "Tree", _icon(v, "checkbox_checked"))
	t.set_icon(
			"checked_disabled",
			"Tree",
			_icon(v, "checkbox_checked_disabled")
	)
	t.set_icon(
			"unchecked",
			"Tree",
			_icon(v, "checkbox_unchecked")
	)
	t.set_icon(
			"unchecked_disabled",
			"Tree",
			_icon(v, "checkbox_unchecked_disabled")
	)
	t.set_icon(
			"indeterminate",
			"Tree",
			_icon(v, "checkbox_indeterminate")
	)
	t.set_icon(
			"indeterminate_disabled",
			"Tree",
			_icon(v, "checkbox_indeterminate_disabled")
	)
	t.set_icon("scroll_hint", "Tree", _icon(v, "scroll_hint_v"))
	t.set_icon("select_arrow", "Tree", _icon(v, "arrow_down_12"))
	t.set_icon("updown", "Tree", _icon(v, "updown_16"))
	t.set_color("font_color", "Tree", p["text_primary"])
	t.set_color("font_hovered_color", "Tree", p["text_primary"])
	t.set_color(
			"font_hovered_dimmed_color",
			"Tree",
			p["text_secondary"]
	)
	t.set_color("font_selected_color", "Tree", p["text_primary"])
	t.set_color(
			"font_hovered_selected_color",
			"Tree",
			p["text_primary"]
	)
	t.set_color(
			"font_disabled_color",
			"Tree",
			p["text_disabled"]
	)
	t.set_color("font_outline_color", "Tree", Color.TRANSPARENT)
	t.set_color(
			"title_button_color",
			"Tree",
			p["text_secondary"]
	)
	t.set_color(
			"custom_button_font_highlight",
			"Tree",
			p["accent"]
	)
	t.set_color("guide_color", "Tree", p["guide"])
	t.set_color("drop_position_color", "Tree", p["accent"])
	t.set_color("drop_on_item_color", "Tree", p["accent_subtle"])
	t.set_color(
			"relationship_line_color",
			"Tree",
			p["border_subtle"]
	)
	t.set_color(
			"parent_hl_line_color",
			"Tree",
			p["border_hover"]
	)
	t.set_color(
			"children_hl_line_color",
			"Tree",
			p["border_default"]
	)
	t.set_color("scroll_hint_color", "Tree", p["shadow"])
	t.set_constant("button_margin", "Tree", 4)
	t.set_constant("check_h_separation", "Tree", 6)
	t.set_constant("children_hl_line_width", "Tree", 1)
	t.set_constant("dragging_unfold_wait_msec", "Tree", 500)
	t.set_constant("draw_guides", "Tree", 1)
	t.set_constant("draw_relationship_lines", "Tree", 0)
	t.set_constant("h_separation", "Tree", 6)
	t.set_constant("v_separation", "Tree", 5)
	t.set_constant("icon_h_separation", "Tree", 6)
	t.set_constant("icon_max_width", "Tree", 0)
	t.set_constant("inner_item_margin_left", "Tree", 0)
	t.set_constant("inner_item_margin_right", "Tree", 0)
	t.set_constant("inner_item_margin_top", "Tree", 0)
	t.set_constant("inner_item_margin_bottom", "Tree", 0)
	t.set_constant("item_margin", "Tree", 16)
	t.set_constant("outline_size", "Tree", 0)
	t.set_constant("parent_hl_line_margin", "Tree", 0)
	t.set_constant("parent_hl_line_width", "Tree", 1)
	t.set_constant("relationship_line_width", "Tree", 1)
	t.set_constant("scroll_border", "Tree", 4)
	t.set_constant("scroll_speed", "Tree", 12)
	t.set_constant("scrollbar_h_separation", "Tree", 4)
	t.set_constant("scrollbar_v_separation", "Tree", 4)
	t.set_constant("scrollbar_margin_left", "Tree", -1)
	t.set_constant("scrollbar_margin_top", "Tree", -1)
	t.set_constant("scrollbar_margin_right", "Tree", -1)
	t.set_constant("scrollbar_margin_bottom", "Tree", -1)
	t.set_font("font", "Tree", f_reg)
	t.set_font("title_button_font", "Tree", f_semi)
	t.set_font_size("font_size", "Tree", 16)
	t.set_font_size("title_button_font_size", "Tree", 15)

	# ── 14. FoldableContainer (with ALL mirrored arrows!) ──
	var fold_body := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			0,
			12,
			10,
			12,
			12
	)
	fold_body.corner_radius_bottom_left = 8
	fold_body.corner_radius_bottom_right = 8
	fold_body.border_width_top = 0
	var fold_head := _sb_flat(
			p["surface_3"],
			p["border_subtle"],
			1,
			0,
			12,
			8,
			12,
			8
	)
	fold_head.corner_radius_top_left = 8
	fold_head.corner_radius_top_right = 8
	var fold_head_hov := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			0,
			12,
			8,
			12,
			8
	)
	fold_head_hov.corner_radius_top_left = 8
	fold_head_hov.corner_radius_top_right = 8
	var fold_col := _sb_flat(
			p["surface_3"],
			p["border_subtle"],
			1,
			8,
			12,
			8,
			12,
			8
	)
	var fold_col_hov := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			8,
			12,
			8,
			12,
			8
	)
	t.set_stylebox("panel", "FoldableContainer", fold_body)
	t.set_stylebox("title_panel", "FoldableContainer", fold_head)
	t.set_stylebox(
			"title_hover_panel",
			"FoldableContainer",
			fold_head_hov
	)
	t.set_stylebox(
			"title_collapsed_panel",
			"FoldableContainer",
			fold_col
	)
	t.set_stylebox(
			"title_collapsed_hover_panel",
			"FoldableContainer",
			fold_col_hov
	)
	t.set_stylebox("focus", "FoldableContainer", focus_ring)
	t.set_icon(
			"expanded_arrow",
			"FoldableContainer",
			_icon(v, "arrow_down_16")
	)
	t.set_icon(
			"expanded_arrow_mirrored",
			"FoldableContainer",
			_icon(v, "arrow_down_16")
	)
	t.set_icon(
			"folded_arrow",
			"FoldableContainer",
			_icon(v, "arrow_right_16")
	)
	t.set_icon(
			"folded_arrow_mirrored",
			"FoldableContainer",
			_icon(v, "arrow_left_16")
	)
	t.set_color(
			"font_color",
			"FoldableContainer",
			p["text_primary"]
	)
	t.set_color(
			"hover_font_color",
			"FoldableContainer",
			p["text_primary"]
	)
	t.set_color(
			"collapsed_font_color",
			"FoldableContainer",
			p["text_secondary"]
	)
	t.set_color(
			"font_outline_color",
			"FoldableContainer",
			Color.TRANSPARENT
	)
	t.set_constant("h_separation", "FoldableContainer", 6)
	t.set_constant("outline_size", "FoldableContainer", 0)
	t.set_font("font", "FoldableContainer", f_semi)
	t.set_font_size("font_size", "FoldableContainer", 15)

	# ── 15. ColorPicker / ColorPickerButton / ColorPresetButton ──
	t.set_stylebox(
			"picker_focus_circle",
			"ColorPicker",
			_sb_focus(p["accent_focus"], 999, 1.0)
	)
	t.set_stylebox(
			"picker_focus_rectangle",
			"ColorPicker",
			focus_ring_sm
	)
	t.set_stylebox("sample_focus", "ColorPicker", focus_ring_sm)
	t.set_icon(
			"add_preset",
			"ColorPicker",
			_icon(v, "add_preset")
	)
	t.set_icon("bar_arrow", "ColorPicker", _icon(v, "bar_arrow"))
	t.set_icon(
			"color_copy",
			"ColorPicker",
			_icon(v, "color_copy")
	)
	t.set_icon("color_hue", "ColorPicker", _icon(v, "color_hue"))
	t.set_icon(
			"color_script",
			"ColorPicker",
			_icon(v, "color_script")
	)
	t.set_icon(
			"expanded_arrow",
			"ColorPicker",
			_icon(v, "arrow_down_16")
	)
	t.set_icon(
			"folded_arrow",
			"ColorPicker",
			_icon(v, "arrow_right_16")
	)
	t.set_icon("menu_option", "ColorPicker", _icon(v, "menu"))
	t.set_icon(
			"overbright_indicator",
			"ColorPicker",
			_icon(v, "overbright")
	)
	t.set_icon(
			"picker_cursor",
			"ColorPicker",
			_icon(v, "picker_cursor")
	)
	t.set_icon(
			"picker_cursor_bg",
			"ColorPicker",
			_icon(v, "picker_cursor_bg")
	)
	t.set_icon(
			"sample_bg",
			"ColorPicker",
			_icon(v, "checker_bg")
	)
	t.set_icon(
			"sample_revert",
			"ColorPicker",
			_icon(v, "sample_revert")
	)
	t.set_icon(
			"screen_picker",
			"ColorPicker",
			_icon(v, "screen_picker")
	)
	t.set_icon(
			"shape_circle",
			"ColorPicker",
			_icon(v, "shape_circle")
	)
	t.set_icon(
			"shape_rect",
			"ColorPicker",
			_icon(v, "shape_rect")
	)
	t.set_icon(
			"shape_rect_wheel",
			"ColorPicker",
			_icon(v, "shape_rect_wheel")
	)
	t.set_color(
			"focused_not_editing_cursor_color",
			"ColorPicker",
			p["accent"]
	)
	t.set_constant("center_slider_grabbers", "ColorPicker", 1)
	t.set_constant("h_width", "ColorPicker", 28)
	t.set_constant("label_width", "ColorPicker", 12)
	t.set_constant("margin", "ColorPicker", 6)
	t.set_constant("sv_height", "ColorPicker", 240)
	t.set_constant("sv_width", "ColorPicker", 240)

	t.set_stylebox("normal", "ColorPickerButton", btn_normal)
	t.set_stylebox("hover", "ColorPickerButton", btn_hover)
	t.set_stylebox("pressed", "ColorPickerButton", btn_pressed)
	t.set_stylebox("disabled", "ColorPickerButton", btn_disabled)
	t.set_stylebox("focus", "ColorPickerButton", focus_ring)
	t.set_icon("bg", "ColorPickerButton", _icon(v, "checker_bg"))
	t.set_color(
			"font_color",
			"ColorPickerButton",
			p["text_primary"]
	)
	t.set_color(
			"font_hover_color",
			"ColorPickerButton",
			p["text_primary"]
	)
	t.set_color(
			"font_focus_color",
			"ColorPickerButton",
			p["text_primary"]
	)
	t.set_color(
			"font_pressed_color",
			"ColorPickerButton",
			p["accent"]
	)
	t.set_color(
			"font_disabled_color",
			"ColorPickerButton",
			p["text_disabled"]
	)
	t.set_color(
			"font_outline_color",
			"ColorPickerButton",
			Color.TRANSPARENT
	)
	t.set_constant("h_separation", "ColorPickerButton", 6)
	t.set_constant("outline_size", "ColorPickerButton", 0)
	t.set_font("font", "ColorPickerButton", f_reg)
	t.set_font_size("font_size", "ColorPickerButton", 15)

	t.set_type_variation("ColorPresetButton", "Button")
	t.set_stylebox(
			"preset_fg",
			"ColorPresetButton",
			_sb_flat(
					Color.WHITE,
					p["border_default"],
					1,
					5,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"preset_focus",
			"ColorPresetButton",
			focus_ring_sm
	)
	t.set_icon(
			"overbright_indicator",
			"ColorPresetButton",
			_icon(v, "overbright")
	)
	t.set_icon(
			"preset_bg",
			"ColorPresetButton",
			_icon(v, "checker_bg")
	)

	# ── 16. FileDialog ──
	t.set_icon("back_folder", "FileDialog", _icon(v, "fd_back"))
	t.set_icon(
			"forward_folder",
			"FileDialog",
			_icon(v, "fd_forward")
	)
	t.set_icon(
			"parent_folder",
			"FileDialog",
			_icon(v, "fd_parent")
	)
	t.set_icon("reload", "FileDialog", _icon(v, "fd_reload"))
	t.set_icon(
			"create_folder",
			"FileDialog",
			_icon(v, "fd_create_folder")
	)
	t.set_icon("clear", "FileDialog", _icon(v, "clear"))
	t.set_icon("favorite", "FileDialog", _icon(v, "fd_favorite"))
	t.set_icon(
			"favorite_up",
			"FileDialog",
			_icon(v, "fd_fav_up")
	)
	t.set_icon(
			"favorite_down",
			"FileDialog",
			_icon(v, "fd_fav_down")
	)
	t.set_icon("file", "FileDialog", _icon(v, "fd_file"))
	t.set_icon("folder", "FileDialog", _icon(v, "fd_folder"))
	t.set_icon(
			"file_thumbnail",
			"FileDialog",
			_icon(v, "fd_file_thumb")
	)
	t.set_icon(
			"folder_thumbnail",
			"FileDialog",
			_icon(v, "fd_folder_thumb")
	)
	t.set_icon(
			"list_mode",
			"FileDialog",
			_icon(v, "fd_list_mode")
	)
	t.set_icon(
			"thumbnail_mode",
			"FileDialog",
			_icon(v, "fd_thumb_mode")
	)
	t.set_icon("sort", "FileDialog", _icon(v, "fd_sort"))
	t.set_icon(
			"toggle_hidden",
			"FileDialog",
			_icon(v, "fd_toggle_hidden")
	)
	t.set_icon(
			"toggle_filename_filter",
			"FileDialog",
			_icon(v, "fd_filter")
	)
	t.set_icon("save", "FileDialog", _icon(v, "fd_save"))
	t.set_icon("load", "FileDialog", _icon(v, "fd_load"))
	t.set_icon(
			"menu_copy_path",
			"FileDialog",
			_icon(v, "color_copy")
	)
	t.set_icon(
			"menu_delete",
			"FileDialog",
			_icon(v, "fd_delete")
	)
	t.set_icon(
			"menu_new_folder",
			"FileDialog",
			_icon(v, "fd_create_folder")
	)
	t.set_icon(
			"menu_open_bundle",
			"FileDialog",
			_icon(v, "fd_external")
	)
	t.set_icon(
			"menu_refresh",
			"FileDialog",
			_icon(v, "fd_reload")
	)
	t.set_icon(
			"menu_show_in_file_manager",
			"FileDialog",
			_icon(v, "fd_external")
	)
	t.set_color(
			"folder_icon_color",
			"FileDialog",
			p["folder_icon"]
	)
	t.set_color("file_icon_color", "FileDialog", p["file_icon"])
	t.set_color(
			"file_disabled_color",
			"FileDialog",
			p["text_disabled"]
	)
	t.set_constant("thumbnail_size", "FileDialog", 64)

	# ── 17. GraphEdit / GraphEditMinimap / GraphNode / GraphFrame ──
	t.set_stylebox(
			"panel",
			"GraphEdit",
			_sb_flat(
					p["canvas"],
					p["border_subtle"],
					1,
					8,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox("panel_focus", "GraphEdit", focus_ring)
	t.set_stylebox(
			"menu_panel",
			"GraphEdit",
			_sb_flat(
					p["surface_overlay"],
					p["border_default"],
					1,
					8,
					6,
					4,
					6,
					4,
					p["shadow_soft"],
					6,
					Vector2(0, 2)
			)
	)
	t.set_icon(
			"grid_toggle",
			"GraphEdit",
			_icon(v, "grid_toggle")
	)
	t.set_icon("layout", "GraphEdit", _icon(v, "graph_layout"))
	t.set_icon(
			"minimap_toggle",
			"GraphEdit",
			_icon(v, "minimap_toggle")
	)
	t.set_icon(
			"snapping_toggle",
			"GraphEdit",
			_icon(v, "snapping_toggle")
	)
	t.set_icon("zoom_in", "GraphEdit", _icon(v, "zoom_in"))
	t.set_icon("zoom_out", "GraphEdit", _icon(v, "zoom_out"))
	t.set_icon("zoom_reset", "GraphEdit", _icon(v, "zoom_reset"))
	t.set_color("grid_major", "GraphEdit", p["grid_major"])
	t.set_color("grid_minor", "GraphEdit", p["grid_minor"])
	t.set_color(
			"selection_fill",
			"GraphEdit",
			p["accent_subtle"]
	)
	t.set_color("selection_stroke", "GraphEdit", p["accent"])
	t.set_color("activity", "GraphEdit", p["accent"])
	t.set_color(
			"connection_hover_tint_color",
			"GraphEdit",
			p["accent_hover"]
	)
	t.set_color("connection_rim_color", "GraphEdit", p["canvas"])
	t.set_color(
			"connection_valid_target_tint_color",
			"GraphEdit",
			p["success"]
	)
	t.set_constant("connection_hover_thickness", "GraphEdit", 2)
	t.set_constant("port_hotzone_inner_extent", "GraphEdit", 22)
	t.set_constant("port_hotzone_outer_extent", "GraphEdit", 26)

	t.set_stylebox(
			"panel",
			"GraphEditMinimap",
			_sb_flat(
					p["surface_overlay"] * Color(1, 1, 1, 0.9),
					p["border_default"],
					1,
					8,
					4,
					4,
					4,
					4
			)
	)
	t.set_stylebox(
			"camera",
			"GraphEditMinimap",
			_sb_flat(
					p["accent_subtle"],
					p["accent"],
					1,
					4,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"node",
			"GraphEditMinimap",
			_sb_flat(
					p["border_hover"],
					Color.TRANSPARENT,
					0,
					3,
					0,
					0,
					0,
					0
			)
	)
	t.set_icon(
			"resizer",
			"GraphEditMinimap",
			_icon(v, "resizer")
	)
	t.set_color(
			"resizer_color",
			"GraphEditMinimap",
			p["text_muted"]
	)

	var gn_panel := _sb_flat(
			p["surface_1"],
			p["border_default"],
			1,
			0,
			10,
			8,
			10,
			10,
			p["shadow_soft"],
			6,
			Vector2(0, 3)
	)
	gn_panel.corner_radius_bottom_left = 8
	gn_panel.corner_radius_bottom_right = 8
	var gn_panel_sel := _sb_flat(
			p["surface_1"],
			p["accent"],
			2,
			0,
			10,
			8,
			10,
			10,
			p["shadow"],
			10,
			Vector2(0, 4)
	)
	gn_panel_sel.corner_radius_bottom_left = 8
	gn_panel_sel.corner_radius_bottom_right = 8
	var gn_title := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			0,
			10,
			6,
			10,
			6
	)
	gn_title.corner_radius_top_left = 8
	gn_title.corner_radius_top_right = 8
	gn_title.border_width_bottom = 0
	var gn_title_sel := _sb_flat(
			p["accent"],
			p["accent"],
			1,
			0,
			10,
			6,
			10,
			6
	)
	gn_title_sel.corner_radius_top_left = 8
	gn_title_sel.corner_radius_top_right = 8
	gn_title_sel.border_width_bottom = 0
	t.set_stylebox("panel", "GraphNode", gn_panel)
	t.set_stylebox("panel_selected", "GraphNode", gn_panel_sel)
	t.set_stylebox("panel_focus", "GraphNode", focus_ring)
	t.set_stylebox("titlebar", "GraphNode", gn_title)
	t.set_stylebox(
			"titlebar_selected",
			"GraphNode",
			gn_title_sel
	)
	t.set_stylebox("slot", "GraphNode", empty_0)
	t.set_stylebox(
			"slot_selected",
			"GraphNode",
			_sb_flat(
					p["accent_subtle"],
					Color.TRANSPARENT,
					0,
					4,
					0,
					0,
					0,
					0
			)
	)
	t.set_icon("port", "GraphNode", _icon(v, "graph_port"))
	t.set_icon("resizer", "GraphNode", _icon(v, "resizer"))
	t.set_color("resizer_color", "GraphNode", p["text_muted"])
	t.set_constant("port_h_offset", "GraphNode", 0)
	t.set_constant("separation", "GraphNode", 4)

	t.set_type_variation("GraphNodeTitleLabel", "Label")
	t.set_stylebox("normal", "GraphNodeTitleLabel", empty_0)
	t.set_color(
			"font_color",
			"GraphNodeTitleLabel",
			p["text_primary"]
	)
	t.set_color(
			"font_outline_color",
			"GraphNodeTitleLabel",
			Color.TRANSPARENT
	)
	t.set_color(
			"font_shadow_color",
			"GraphNodeTitleLabel",
			Color.TRANSPARENT
	)
	t.set_constant("line_spacing", "GraphNodeTitleLabel", 3)
	t.set_constant("outline_size", "GraphNodeTitleLabel", 0)
	t.set_constant("shadow_offset_x", "GraphNodeTitleLabel", 0)
	t.set_constant("shadow_offset_y", "GraphNodeTitleLabel", 0)
	t.set_constant(
			"shadow_outline_size",
			"GraphNodeTitleLabel",
			0
	)
	t.set_font("font", "GraphNodeTitleLabel", f_semi)
	t.set_font_size("font_size", "GraphNodeTitleLabel", 14)

	t.set_stylebox(
			"panel",
			"GraphFrame",
			_sb_flat(
					p["surface_2"] * Color(1, 1, 1, 0.55),
					p["border_default"],
					1,
					10,
					12,
					12,
					12,
					12
			)
	)
	t.set_stylebox(
			"panel_selected",
			"GraphFrame",
			_sb_flat(
					p["accent_subtle"],
					p["accent"],
					2,
					10,
					12,
					12,
					12,
					12
			)
	)
	t.set_stylebox("titlebar", "GraphFrame", empty_0)
	t.set_stylebox("titlebar_selected", "GraphFrame", empty_0)
	t.set_icon("resizer", "GraphFrame", _icon(v, "resizer"))
	t.set_color("resizer_color", "GraphFrame", p["text_muted"])

	t.set_type_variation("GraphFrameTitleLabel", "Label")
	t.set_stylebox("normal", "GraphFrameTitleLabel", empty_0)
	t.set_color(
			"font_color",
			"GraphFrameTitleLabel",
			p["text_primary"]
	)
	t.set_color(
			"font_outline_color",
			"GraphFrameTitleLabel",
			Color.TRANSPARENT
	)
	t.set_color(
			"font_shadow_color",
			"GraphFrameTitleLabel",
			Color.TRANSPARENT
	)
	t.set_constant("line_spacing", "GraphFrameTitleLabel", 3)
	t.set_constant("outline_size", "GraphFrameTitleLabel", 0)
	t.set_constant("shadow_offset_x", "GraphFrameTitleLabel", 0)
	t.set_constant("shadow_offset_y", "GraphFrameTitleLabel", 0)
	t.set_constant(
			"shadow_outline_size",
			"GraphFrameTitleLabel",
			0
	)
	t.set_font("font", "GraphFrameTitleLabel", f_semi)
	t.set_font_size("font_size", "GraphFrameTitleLabel", 20)

	# ── 18. Window / TooltipPanel / TooltipLabel / Icons / Debug / VirtualJoystick ──
	var win_border := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			10,
			8,
			36,
			8,
			8,
			p["shadow"],
			16,
			Vector2(0, 6)
	)
	win_border.expand_margin_left = 8
	win_border.expand_margin_right = 8
	win_border.expand_margin_top = 36
	win_border.expand_margin_bottom = 8
	var win_unfoc := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			10,
			8,
			36,
			8,
			8,
			p["shadow_soft"],
			10,
			Vector2(0, 4)
	)
	win_unfoc.expand_margin_left = 8
	win_unfoc.expand_margin_right = 8
	win_unfoc.expand_margin_top = 36
	win_unfoc.expand_margin_bottom = 8
	t.set_stylebox("embedded_border", "Window", win_border)
	t.set_stylebox(
			"embedded_unfocused_border",
			"Window",
			win_unfoc
	)
	t.set_icon("close", "Window", _icon(v, "close"))
	t.set_icon(
			"close_pressed",
			"Window",
			_icon(v, "close_pressed")
	)
	t.set_color("title_color", "Window", p["text_primary"])
	t.set_color(
			"title_outline_modulate",
			"Window",
			Color.TRANSPARENT
	)
	t.set_constant("close_h_offset", "Window", 20)
	t.set_constant("close_v_offset", "Window", 24)
	t.set_constant("resize_margin", "Window", 5)
	t.set_constant("title_height", "Window", 36)
	t.set_constant("title_outline_size", "Window", 0)
	t.set_font("title_font", "Window", f_semi)
	t.set_font_size("title_font_size", "Window", 15)

	t.set_type_variation("TooltipPanel", "PanelContainer")
	t.set_stylebox(
			"panel",
			"TooltipPanel",
			_sb_flat(
					p["surface_overlay"],
					p["border_default"],
					1,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_type_variation("TooltipLabel", "Label")
	t.set_color("font_color", "TooltipLabel", p["text_primary"])
	t.set_color(
			"font_outline_color",
			"TooltipLabel",
			Color.TRANSPARENT
	)
	t.set_color(
			"font_shadow_color",
			"TooltipLabel",
			Color.TRANSPARENT
	)
	t.set_constant("outline_size", "TooltipLabel", 0)
	t.set_constant("shadow_offset_x", "TooltipLabel", 0)
	t.set_constant("shadow_offset_y", "TooltipLabel", 0)
	t.set_font("font", "TooltipLabel", f_reg)
	t.set_font_size("font_size", "TooltipLabel", 13)

	t.set_icon("close", "Icons", _icon(v, "close"))
	t.set_icon("anchor", "Debug", _icon(v, "debug_anchor"))
	t.set_icon("pivot", "Debug", _icon(v, "debug_pivot"))
	t.set_icon("resize", "Debug", _icon(v, "debug_resize"))

	t.set_stylebox(
			"normal_joystick",
			"VirtualJoystick",
			_sb_flat(
					p["surface_2"] * Color(1, 1, 1, 0.55),
					p["border_default"],
					2,
					999,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"pressed_joystick",
			"VirtualJoystick",
			_sb_flat(
					p["surface_2"] * Color(1, 1, 1, 0.72),
					p["accent"],
					2,
					999,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"normal_tip",
			"VirtualJoystick",
			_sb_flat(
					p["surface_3"],
					p["border_hover"],
					2,
					999,
					0,
					0,
					0,
					0,
					p["shadow_soft"],
					6,
					Vector2(0, 2)
			)
	)
	t.set_stylebox(
			"pressed_tip",
			"VirtualJoystick",
			_sb_flat(
					p["accent"],
					p["accent_hover"],
					2,
					999,
					0,
					0,
					0,
					0,
					p["shadow"],
					8,
					Vector2(0, 2)
			)
	)

	# ── 19. Bonus Modern TypeVariations ──
	t.set_type_variation("PrimaryButton", "Button")
	t.set_stylebox(
			"normal",
			"PrimaryButton",
			_sb_flat(
					p["accent"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7,
					p["shadow_soft"],
					3,
					Vector2(0, 1)
			)
	)
	t.set_stylebox(
			"hover",
			"PrimaryButton",
			_sb_flat(
					p["accent_hover"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7,
					p["shadow_soft"],
					4,
					Vector2(0, 2)
			)
	)
	t.set_stylebox(
			"pressed",
			"PrimaryButton",
			_sb_flat(
					p["accent_pressed"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"disabled",
			"PrimaryButton",
			_sb_flat(
					p["accent"] * Color(1, 1, 1, 0.35),
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	for ck in [
		"font_color",
		"font_hover_color",
		"font_focus_color",
		"font_pressed_color",
		"font_hover_pressed_color",
		"icon_normal_color",
		"icon_hover_color",
		"icon_pressed_color",
	]:
		t.set_color(ck, "PrimaryButton", p["text_on_accent"])
	t.set_color(
			"font_disabled_color",
			"PrimaryButton",
			p["text_on_accent"] * Color(1, 1, 1, 0.6)
	)
	t.set_font("font", "PrimaryButton", f_semi)

	t.set_type_variation("DangerButton", "Button")
	t.set_stylebox(
			"normal",
			"DangerButton",
			_sb_flat(
					p["danger"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"hover",
			"DangerButton",
			_sb_flat(
					p["danger_hover"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"pressed",
			"DangerButton",
			_sb_flat(
					p["danger_pressed"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"disabled",
			"DangerButton",
			_sb_flat(
					p["danger"] * Color(1, 1, 1, 0.35),
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	for ck in [
		"font_color",
		"font_hover_color",
		"font_focus_color",
		"font_pressed_color",
		"font_hover_pressed_color",
	]:
		t.set_color(ck, "DangerButton", p["text_on_accent"])
	t.set_font("font", "DangerButton", f_semi)

	t.set_type_variation("SuccessButton", "Button")
	t.set_stylebox(
			"normal",
			"SuccessButton",
			_sb_flat(
					p["success"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"hover",
			"SuccessButton",
			_sb_flat(
					p["success_hover"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"pressed",
			"SuccessButton",
			_sb_flat(
					p["success_pressed"],
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	t.set_stylebox(
			"disabled",
			"SuccessButton",
			_sb_flat(
					p["success"] * Color(1, 1, 1, 0.35),
					Color.TRANSPARENT,
					0,
					7,
					14,
					7,
					14,
					7
			)
	)
	for ck in [
		"font_color",
		"font_hover_color",
		"font_focus_color",
		"font_pressed_color",
		"font_hover_pressed_color",
	]:
		t.set_color(ck, "SuccessButton", p["text_on_accent"])
	t.set_font("font", "SuccessButton", f_semi)

	t.set_type_variation("GhostButton", "Button")
	t.set_stylebox(
			"normal",
			"GhostButton",
			_sb_empty(12, 7, 12, 7)
	)
	t.set_stylebox(
			"hover",
			"GhostButton",
			_sb_flat(
					p["surface_hover"],
					Color.TRANSPARENT,
					0,
					7,
					12,
					7,
					12,
					7
			)
	)
	t.set_stylebox(
			"pressed",
			"GhostButton",
			_sb_flat(
					p["surface_pressed"],
					Color.TRANSPARENT,
					0,
					7,
					12,
					7,
					12,
					7
			)
	)
	t.set_stylebox(
			"disabled",
			"GhostButton",
			_sb_empty(12, 7, 12, 7)
	)

	t.set_type_variation("CardPanel", "PanelContainer")
	t.set_stylebox(
			"panel",
			"CardPanel",
			_sb_flat(
					p["surface_1"],
					p["border_subtle"],
					1,
					12,
					16,
					16,
					16,
					16,
					p["shadow_soft"],
					10,
					Vector2(0, 4)
			)
	)

	t.set_type_variation("MutedLabel", "Label")
	t.set_color("font_color", "MutedLabel", p["text_secondary"])

	t.set_type_variation("BadgeLabel", "Label")
	t.set_stylebox(
			"normal",
			"BadgeLabel",
			_sb_flat(
					p["accent_subtle"],
					p["accent"] * Color(1, 1, 1, 0.35),
					1,
					999,
					10,
					3,
					10,
					3
			)
	)
	t.set_color("font_color", "BadgeLabel", p["accent"])
	t.set_font("font", "BadgeLabel", f_semi)
	t.set_font_size("font_size", "BadgeLabel", 12)

	# ── 20. Native Godot 4.8 Theme UI Sound Effects ──
	_apply_sounds(t)

	return t


static func _apply_sounds(t: Theme) -> void:
	var s_hover := _sound("ui_hover")
	var s_focus := _sound("ui_focus")
	var s_click := _sound("ui_click")
	var s_toggle_on := _sound("ui_toggle_on")
	var s_toggle_off := _sound("ui_toggle_off")
	var s_disabled := _sound("ui_disabled")
	var s_select := _sound("ui_select")
	var s_drag_start := _sound("ui_drag_start")
	var s_drag_end := _sound("ui_drag_end")
	var s_tick := _sound("ui_tick")
	var s_key := _sound("ui_key_tap")
	var s_caret := _sound("ui_caret")
	var s_submit := _sound("ui_submit")

	for btn_type in [
		"BaseButton",
		"Button",
		"OptionButton",
		"MenuButton",
		"LinkButton",
		"ColorPickerButton",
	]:
		t.set_sound("hover_sound", btn_type, s_hover)
		t.set_sound("focus_sound", btn_type, s_focus)
		t.set_sound("pressed_sound", btn_type, s_click)
		t.set_sound(
				"pressed_disabled_sound",
				btn_type,
				s_disabled
		)

	for toggle_type in ["CheckBox", "CheckButton"]:
		t.set_sound("hover_sound", toggle_type, s_hover)
		t.set_sound("focus_sound", toggle_type, s_focus)
		t.set_sound("pressed_sound", toggle_type, s_toggle_on)
		t.set_sound(
				"pressed_disabled_sound",
				toggle_type,
				s_disabled
		)

	t.set_sound(
			"expanded_sound",
			"FoldableContainer",
			s_toggle_on
	)
	t.set_sound(
			"folded_sound",
			"FoldableContainer",
			s_toggle_off
	)
	t.set_sound("focus_sound", "FoldableContainer", s_focus)

	t.set_sound("focus_sound", "ItemList", s_focus)
	t.set_sound("item_hovered_sound", "ItemList", s_hover)
	t.set_sound("item_selected_sound", "ItemList", s_select)
	t.set_sound(
			"item_selected_disabled_sound",
			"ItemList",
			s_disabled
	)

	t.set_sound("focus_sound", "Tree", s_focus)
	t.set_sound("item_hovered_sound", "Tree", s_hover)
	t.set_sound("item_selected_sound", "Tree", s_select)

	t.set_sound("item_hovered_sound", "PopupMenu", s_hover)
	t.set_sound("item_activated_sound", "PopupMenu", s_select)
	t.set_sound(
			"item_activated_disabled_sound",
			"PopupMenu",
			s_disabled
	)

	for tab_type in ["TabBar", "TabContainer"]:
		t.set_sound("hover_sound", tab_type, s_hover)
		t.set_sound("focus_sound", tab_type, s_focus)
		t.set_sound("pressed_sound", tab_type, s_select)
		t.set_sound(
				"pressed_disabled_sound",
				tab_type,
				s_disabled
		)
		t.set_sound("drag_started_sound", tab_type, s_drag_start)
		t.set_sound("drag_ended_sound", tab_type, s_drag_end)

	for sb_type in ["ScrollBar", "HScrollBar", "VScrollBar"]:
		t.set_sound("drag_started_sound", sb_type, s_drag_start)
		t.set_sound("drag_ended_sound", sb_type, s_drag_end)
		t.set_sound("value_changed_sound", sb_type, s_tick)
		t.set_sound(
				"value_change_rejected_sound",
				sb_type,
				s_disabled
		)

	for sl_type in ["Slider", "HSlider", "VSlider"]:
		t.set_sound("focus_sound", sl_type, s_focus)
		t.set_sound("drag_started_sound", sl_type, s_drag_start)
		t.set_sound("drag_ended_sound", sl_type, s_drag_end)
		t.set_sound("value_changed_sound", sl_type, s_tick)
		t.set_sound(
				"value_change_rejected_sound",
				sl_type,
				s_disabled
		)

	t.set_sound("focus_sound", "SpinBox", s_focus)
	t.set_sound("pressed_sound", "SpinBox", s_click)
	t.set_sound("pressed_disabled_sound", "SpinBox", s_disabled)

	t.set_sound("focus_sound", "LineEdit", s_focus)
	t.set_sound("text_changed_sound", "LineEdit", s_key)
	t.set_sound(
			"text_change_rejected_sound",
			"LineEdit",
			s_disabled
	)
	t.set_sound("text_submitted_sound", "LineEdit", s_submit)
	t.set_sound("caret_moved_sound", "LineEdit", s_caret)
	t.set_sound(
			"caret_move_rejected_sound",
			"LineEdit",
			s_disabled
	)

	for te_type in ["TextEdit", "CodeEdit"]:
		t.set_sound("focus_sound", te_type, s_focus)
		t.set_sound("text_changed_sound", te_type, s_key)
		t.set_sound(
				"text_change_rejected_sound",
				te_type,
				s_disabled
		)
		t.set_sound("caret_moved_sound", te_type, s_caret)
		t.set_sound(
				"caret_move_rejected_sound",
				te_type,
				s_disabled
		)


static func build_editor_theme(
		p: Dictionary,
		fonts: Dictionary
) -> Theme:
	var t := build_theme(p, fonts)

	var f_reg: Font = fonts["regular"]
	var f_med: Font = fonts["medium"]
	var f_semi: Font = fonts["semibold"]
	var f_bold: Font = fonts["bold"]
	var f_ita: Font = fonts["italic"]
	var f_mono: Font = fonts["mono"]

	# Clear hardcoded font_size overrides in the Editor theme so Godot's native EDSCALE
	# (100% / 125% / 150% / 200% HiDPI scaling) and EditorSettings font size apply cleanly!
	t.default_font_size = -1
	for type_name in t.get_type_list():
		for fs_name in t.get_font_size_list(type_name):
			t.clear_font_size(fs_name, type_name)

	var e_btn_norm := _sb_flat(
			p["surface_3"],
			p["border_default"],
			1,
			5,
			8,
			4,
			8,
			4
	)
	var e_btn_hov := _sb_flat(
			p["surface_hover"],
			p["border_hover"],
			1,
			5,
			8,
			4,
			8,
			4
	)
	var e_btn_pr := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			5,
			8,
			4,
			8,
			4
	)
	var e_btn_dis := _sb_flat(
			p["surface_disabled"],
			p["border_disabled"],
			1,
			5,
			8,
			4,
			8,
			4
	)
	t.set_stylebox("normal", "Button", e_btn_norm)
	t.set_stylebox("hover", "Button", e_btn_hov)
	t.set_stylebox("pressed", "Button", e_btn_pr)
	t.set_stylebox("hover_pressed", "Button", e_btn_pr)
	t.set_stylebox("disabled", "Button", e_btn_dis)
	t.set_constant("align_to_largest_stylebox", "Button", 1)

	# Keep FlatButton / FlatMenuButton / RunBarButton padding identical across ALL states
	# so icons in toolbars and the top-right EditorRunBar never jump or shift on hover.
	var e_flat_empty := _sb_empty(4, 4, 4, 4)
	var e_flat_hov := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			5,
			4,
			4,
			4,
			4
	)
	var e_flat_pr := _sb_flat(
			p["surface_pressed"],
			Color.TRANSPARENT,
			0,
			5,
			4,
			4,
			4,
			4
	)
	for ft in ["FlatButton", "FlatMenuButton", "MenuButton"]:
		t.set_stylebox("normal", ft, e_flat_empty)
		t.set_stylebox("hover", ft, e_flat_hov)
		t.set_stylebox("pressed", ft, e_flat_pr)
		t.set_stylebox("hover_pressed", ft, e_flat_pr)
		t.set_stylebox("disabled", ft, e_flat_empty)

	var e_run_empty := _sb_empty(5, 4, 5, 4)
	var e_run_hov := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			5,
			5,
			4,
			5,
			4
	)
	var e_run_pr := _sb_flat(
			p["accent_subtle"],
			Color.TRANSPARENT,
			0,
			5,
			5,
			4,
			5,
			4
	)
	t.set_type_variation("RunBarButton", "FlatButton")
	t.set_stylebox("normal", "RunBarButton", e_run_empty)
	t.set_stylebox("hover", "RunBarButton", e_run_hov)
	t.set_stylebox("pressed", "RunBarButton", e_run_pr)
	t.set_stylebox("hover_pressed", "RunBarButton", e_run_pr)
	t.set_stylebox("disabled", "RunBarButton", e_run_empty)
	t.set_constant(
			"align_to_largest_stylebox",
			"RunBarButton",
			1
	)

	for mm_type in [
		"RunBarButtonMovieMakerDisabled",
		"RunBarButtonMovieMakerEnabled",
	]:
		t.set_type_variation(mm_type, "RunBarButton")
		t.set_stylebox("normal", mm_type, e_run_empty)
		t.set_stylebox("hover", mm_type, e_run_hov)
		t.set_stylebox("pressed", mm_type, e_run_pr)
		t.set_stylebox("hover_pressed", mm_type, e_run_pr)
		t.set_stylebox("disabled", mm_type, e_run_empty)

	t.set_stylebox("normal", "ColorPickerButton", e_btn_norm)
	t.set_stylebox("hover", "ColorPickerButton", e_btn_hov)
	t.set_stylebox("pressed", "ColorPickerButton", e_btn_pr)
	t.set_stylebox("disabled", "ColorPickerButton", e_btn_dis)

	t.set_stylebox(
			"normal",
			"OptionButton",
			_sb_flat(
					p["surface_3"],
					p["border_default"],
					1,
					5,
					8,
					4,
					24,
					4
			)
	)
	t.set_stylebox(
			"normal_mirrored",
			"OptionButton",
			_sb_flat(
					p["surface_3"],
					p["border_default"],
					1,
					5,
					24,
					4,
					8,
					4
			)
	)
	t.set_stylebox(
			"hover",
			"OptionButton",
			_sb_flat(
					p["surface_hover"],
					p["border_hover"],
					1,
					5,
					8,
					4,
					24,
					4
			)
	)
	t.set_stylebox(
			"hover_mirrored",
			"OptionButton",
			_sb_flat(
					p["surface_hover"],
					p["border_hover"],
					1,
					5,
					24,
					4,
					8,
					4
			)
	)
	t.set_stylebox(
			"pressed",
			"OptionButton",
			_sb_flat(
					p["surface_pressed"],
					p["accent"],
					1,
					5,
					8,
					4,
					24,
					4
			)
	)
	t.set_stylebox(
			"pressed_mirrored",
			"OptionButton",
			_sb_flat(
					p["surface_pressed"],
					p["accent"],
					1,
					5,
					24,
					4,
					8,
					4
			)
	)
	t.set_stylebox(
			"disabled",
			"OptionButton",
			_sb_flat(
					p["surface_disabled"],
					p["border_disabled"],
					1,
					5,
					8,
					4,
					24,
					4
			)
	)
	t.set_stylebox(
			"disabled_mirrored",
			"OptionButton",
			_sb_flat(
					p["surface_disabled"],
					p["border_disabled"],
					1,
					5,
					24,
					4,
					8,
					4
			)
	)

	var e_inp_norm := _sb_flat(
			p["surface_2"],
			p["border_default"],
			1,
			5,
			7,
			4,
			7,
			4
	)
	var e_inp_foc := _sb_flat(
			p["surface_2"],
			p["accent"],
			2,
			5,
			7,
			4,
			7,
			4
	)
	var e_inp_ro := _sb_flat(
			p["surface_disabled"],
			p["border_subtle"],
			1,
			5,
			7,
			4,
			7,
			4
	)
	for inp_t in ["LineEdit", "TextEdit", "CodeEdit"]:
		t.set_stylebox("normal", inp_t, e_inp_norm)
		t.set_stylebox("focus", inp_t, e_inp_foc)
		t.set_stylebox("read_only", inp_t, e_inp_ro)

	var e_panel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			6,
			6,
			6,
			6,
			6
	)
	t.set_stylebox("panel", "Panel", e_panel)
	t.set_stylebox("panel", "PanelContainer", e_panel)

	var e_tab_sel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			0,
			10,
			5,
			10,
			5
	)
	e_tab_sel.corner_radius_top_left = 5
	e_tab_sel.corner_radius_top_right = 5
	e_tab_sel.border_width_top = 2
	e_tab_sel.border_color = p["accent"]
	e_tab_sel.border_width_bottom = 0
	var e_tab_unsel := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			0,
			10,
			5,
			10,
			5
	)
	e_tab_unsel.corner_radius_top_left = 5
	e_tab_unsel.corner_radius_top_right = 5
	e_tab_unsel.border_width_bottom = 0
	var e_tab_hov := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			0,
			10,
			5,
			10,
			5
	)
	e_tab_hov.corner_radius_top_left = 5
	e_tab_hov.corner_radius_top_right = 5
	e_tab_hov.border_width_bottom = 0
	for tt in ["TabBar", "TabContainer"]:
		t.set_stylebox("tab_selected", tt, e_tab_sel)
		t.set_stylebox("tab_unselected", tt, e_tab_unsel)
		t.set_stylebox("tab_hovered", tt, e_tab_hov)
	var e_tab_panel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			6,
			6,
			6,
			6,
			6
	)
	e_tab_panel.corner_radius_top_left = 0
	t.set_stylebox("panel", "TabContainer", e_tab_panel)

	t.set_constant("v_separation", "Tree", 3)
	t.set_constant("v_separation", "ItemList", 3)
	t.set_constant("separation", "BoxContainer", 4)
	t.set_constant("separation", "HBoxContainer", 4)
	t.set_constant("separation", "VBoxContainer", 4)

	# Editor-specific styles (never overrides EditorIcons so built-in icons stay intact)
	t.set_stylebox(
			"Background",
			"EditorStyles",
			_sb_flat(
					p["canvas"],
					Color.TRANSPARENT,
					0,
					0,
					6,
					6,
					6,
					6
			)
	)
	t.set_stylebox(
			"Content",
			"EditorStyles",
			_sb_flat(
					p["surface_1"],
					p["border_subtle"],
					1,
					6,
					6,
					6,
					6,
					6
			)
	)
	t.set_stylebox(
			"BottomPanel",
			"EditorStyles",
			_sb_flat(
					p["surface_1"],
					p["border_subtle"],
					1,
					6,
					6,
					6,
					6,
					6
			)
	)
	t.set_stylebox(
			"DebuggerPanel",
			"EditorStyles",
			_sb_flat(
					p["surface_1"],
					p["border_subtle"],
					1,
					6,
					6,
					6,
					6,
					6
			)
	)
	t.set_stylebox(
			"ScriptEditor",
			"EditorStyles",
			_sb_flat(
					p["surface_1"],
					p["border_subtle"],
					1,
					6,
					4,
					4,
					4,
					4
			)
	)
	t.set_stylebox(
			"ScriptEditorPanel",
			"EditorStyles",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					6,
					4,
					4,
					4,
					4
			)
	)
	t.set_stylebox(
			"LaunchPadNormal",
			"EditorStyles",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					6,
					4,
					2,
					4,
					2
			)
	)
	t.set_stylebox(
			"LaunchPadMovieMode",
			"EditorStyles",
			_sb_flat(
					p["accent_subtle"],
					p["accent"],
					1,
					6,
					4,
					2,
					4,
					2
			)
	)
	t.set_stylebox(
			"LaunchPadRecoveryMode",
			"EditorStyles",
			_sb_flat(
					p["danger"] * Color(1, 1, 1, 0.2),
					p["danger"],
					1,
					6,
					4,
					2,
					4,
					2
			)
	)
	t.set_stylebox(
			"InspectorActionButton",
			"EditorStyles",
			e_btn_norm
	)
	t.set_stylebox(
			"Focus",
			"EditorStyles",
			_sb_focus(p["accent_focus"], 5, 1.0)
	)

	# Secondary panels & trees (Debugger Stack Frames / Variables / Breakpoints, nested docks, Inspector)
	var e_sec_panel := _sb_flat(
			p["surface_2"],
			p["border_subtle"],
			1,
			6,
			6,
			6,
			6,
			6
	)
	var e_fg_panel := _sb_flat(
			p["surface_1"],
			p["border_subtle"],
			1,
			6,
			6,
			6,
			6,
			6
	)
	var e_dialog_panel := _sb_flat(
			p["surface_1"],
			p["border_default"],
			1,
			8,
			12,
			12,
			12,
			12
	)
	var e_tree_title_n := _sb_flat(
			p["surface_3"],
			p["border_subtle"],
			1,
			4,
			8,
			4,
			8,
			4
	)
	var e_tree_title_h := _sb_flat(
			p["surface_hover"],
			p["border_default"],
			1,
			4,
			8,
			4,
			8,
			4
	)
	var e_tree_title_p := _sb_flat(
			p["surface_pressed"],
			p["accent"],
			1,
			4,
			8,
			4,
			8,
			4
	)
	var e_item_hov := _sb_flat(
			p["surface_hover"],
			Color.TRANSPARENT,
			0,
			4,
			5,
			3,
			5,
			3
	)
	var e_item_hov_dim := _sb_flat(
			p["surface_hover"] * Color(1, 1, 1, 0.5),
			Color.TRANSPARENT,
			0,
			4,
			5,
			3,
			5,
			3
	)
	var e_item_sel := _sb_flat(
			p["accent_subtle"],
			Color.TRANSPARENT,
			0,
			4,
			5,
			3,
			5,
			3
	)
	var e_item_hov_sel := _sb_flat(
			p["accent_subtle_hover"],
			Color.TRANSPARENT,
			0,
			4,
			5,
			3,
			5,
			3
	)
	var e_cursor := _sb_focus(p["accent_focus"], 4, 0.0)
	var e_cursor_u := _sb_focus(p["border_hover"], 4, 0.0)

	# Extra EditorStyles entries
	t.set_stylebox(
			"ContextualToolbar",
			"EditorStyles",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					6,
					6,
					3,
					6,
					3
			)
	)
	t.set_stylebox("PanelForeground", "EditorStyles", e_fg_panel)
	t.set_stylebox(
			"ObjectDBContentWrapper",
			"EditorStyles",
			e_sec_panel
	)
	t.set_stylebox(
			"ObjectDBTitle",
			"EditorStyles",
			e_tree_title_n
	)
	t.set_stylebox(
			"MovieWriterButtonNormal",
			"EditorStyles",
			e_run_empty
	)
	t.set_stylebox(
			"MovieWriterButtonPressed",
			"EditorStyles",
			e_run_pr
	)
	t.set_stylebox(
			"RecoveryModeButton",
			"EditorStyles",
			_sb_flat(
					p["danger"] * Color(1, 1, 1, 0.2),
					p["danger"],
					1,
					5,
					6,
					3,
					6,
					3
			)
	)
	t.set_stylebox(
			"FocusViewport",
			"EditorStyles",
			_sb_focus(p["accent_focus"], 4, 0.0)
	)
	t.set_stylebox(
			"Information3dViewport",
			"EditorStyles",
			_sb_flat(
					p["surface_overlay"] * Color(1, 1, 1, 0.85),
					p["border_subtle"],
					1,
					6,
					8,
					5,
					8,
					5
			)
	)
	t.set_stylebox(
			"TextureRegionPreviewBG",
			"EditorStyles",
			e_sec_panel
	)
	t.set_stylebox(
			"TextureRegionPreviewFG",
			"EditorStyles",
			_sb_empty()
	)
	t.set_stylebox(
			"ThemeEditorPreviewBG",
			"EditorStyles",
			e_sec_panel
	)
	t.set_stylebox(
			"ThemeEditorPreviewFG",
			"EditorStyles",
			_sb_empty()
	)

	#BottomPanel (TabContainer) & BottomPanelButton
	t.set_type_variation("BottomPanel", "TabContainer")
	t.set_stylebox("panel", "BottomPanel", e_tab_panel)
	t.set_stylebox("tab_selected", "BottomPanel", e_tab_sel)
	t.set_stylebox("tab_unselected", "BottomPanel", e_tab_unsel)
	t.set_stylebox("tab_hovered", "BottomPanel", e_tab_hov)
	t.set_stylebox(
			"tabbar_background",
			"BottomPanel",
			_sb_empty()
	)

	# MainMenuBar & MainScreenContainer & Inner/Odd TabContainers
	t.set_type_variation("MainMenuBar", "FlatMenuButton")
	t.set_stylebox("normal", "MainMenuBar", e_flat_empty)
	t.set_stylebox("hover", "MainMenuBar", e_flat_hov)
	t.set_stylebox("pressed", "MainMenuBar", e_flat_pr)
	t.set_stylebox("hover_pressed", "MainMenuBar", e_flat_pr)

	t.set_type_variation("MainScreenContainer", "TabContainer")
	t.set_stylebox(
			"tab_selected",
			"MainScreenContainer",
			e_tab_sel
	)
	t.set_stylebox(
			"tab_unselected",
			"MainScreenContainer",
			e_tab_unsel
	)
	t.set_stylebox(
			"tab_hovered",
			"MainScreenContainer",
			e_tab_hov
	)

	for tb_inner in ["TabBarInner", "TabContainerInner"]:
		t.set_type_variation(
				tb_inner,
				"TabBar" if tb_inner == "TabBarInner" else "TabContainer"
		)
		t.set_stylebox("tab_selected", tb_inner, e_tab_sel)
		t.set_stylebox("tab_unselected", tb_inner, e_tab_unsel)
		t.set_stylebox("tab_hovered", tb_inner, e_tab_hov)
		t.set_stylebox(
				"tab_disabled",
				tb_inner,
				_sb_flat(
						p["surface_disabled"],
						p["border_disabled"],
						1,
						5,
						10,
						5,
						10,
						5
				)
		)
		if tb_inner == "TabContainerInner":
			t.set_stylebox(
					"tabbar_background",
					tb_inner,
					_sb_empty()
			)

	t.set_type_variation("TabContainerOdd", "TabContainer")
	t.set_stylebox("panel", "TabContainerOdd", e_sec_panel)
	t.set_stylebox("tab_selected", "TabContainerOdd", e_tab_sel)
	t.set_stylebox(
			"tabbar_background",
			"TabContainerOdd",
			_sb_empty()
	)

	# Audio Bus (EditorAudioBus / AddBusPanel / EffectsTree)
	t.set_stylebox(
			"normal",
			"EditorAudioBus",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					6,
					8,
					8,
					8,
					8
			)
	)
	t.set_stylebox(
			"master",
			"EditorAudioBus",
			_sb_flat(
					p["surface_3"],
					p["accent"] * Color(1, 1, 1, 0.55),
					1,
					6,
					8,
					8,
					8,
					8
			)
	)
	t.set_stylebox(
			"focus",
			"EditorAudioBus",
			_sb_focus(p["accent_focus"], 6, 0.0)
	)
	t.set_type_variation(
			"EditorAudioBusAddBusPanel",
			"PanelContainer"
	)
	t.set_stylebox(
			"panel",
			"EditorAudioBusAddBusPanel",
			e_sec_panel
	)
	t.set_type_variation("EditorAudioBusEffectsTree", "Tree")
	t.set_stylebox(
			"panel",
			"EditorAudioBusEffectsTree",
			e_sec_panel
	)

	# AssetLib & generic Editor panel/button variations
	t.set_stylebox(
			"bg",
			"AssetLib",
			_sb_flat(
					p["canvas"],
					Color.TRANSPARENT,
					0,
					0,
					6,
					6,
					6,
					6
			)
	)
	t.set_stylebox("panel", "AssetLib", e_fg_panel)
	t.set_stylebox("downloads", "AssetLib", e_sec_panel)

	t.set_type_variation("PanelBackgroundButton", "Button")
	t.set_stylebox(
			"normal",
			"PanelBackgroundButton",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					5,
					8,
					4,
					8,
					4
			)
	)
	t.set_stylebox("hover", "PanelBackgroundButton", e_btn_hov)
	t.set_stylebox("pressed", "PanelBackgroundButton", e_btn_pr)
	t.set_stylebox(
			"disabled",
			"PanelBackgroundButton",
			e_btn_dis
	)

	for pbtn in [
		"EditorLogFilterButton",
		"PreviewLightButton",
		"ProfilerAutostartIndicator",
		"ProjectTagButton",
	]:
		t.set_type_variation(pbtn, "Button")
		t.set_stylebox("normal", pbtn, e_btn_norm)
		t.set_stylebox("hover", pbtn, e_btn_hov)
		t.set_stylebox("pressed", pbtn, e_btn_pr)
		t.set_stylebox("hover_pressed", pbtn, e_btn_pr)
		if pbtn == "PreviewLightButton":
			t.set_stylebox(
					"focus",
					pbtn,
					_sb_focus(p["accent_focus"], 5, 1.0)
			)

	t.set_type_variation(
			"PanelContainerButtonGroup",
			"PanelContainer"
	)
	t.set_stylebox(
			"panel",
			"PanelContainerButtonGroup",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					6,
					3,
					3,
					3,
					3
			)
	)
	t.set_type_variation(
			"PanelContainerTabbarInner",
			"PanelContainer"
	)
	t.set_stylebox(
			"panel",
			"PanelContainerTabbarInner",
			e_sec_panel
	)
	t.set_type_variation("PanelForeground", "Panel")
	t.set_stylebox("panel", "PanelForeground", e_fg_panel)
	t.set_type_variation("GamePanel", "Panel")
	t.set_stylebox("panel", "GamePanel", e_sec_panel)
	t.set_type_variation("ThumbnailButton", "FlatButton")
	t.set_type_variation("TopBarOptionButton", "OptionButton")
	t.set_type_variation("TouchActionsPanelButton", "FlatButton")
	t.set_stylebox(
			"hover",
			"TouchActionsPanelButton",
			e_flat_hov
	)
	t.set_type_variation("VSeparatorButtonGroup", "VSeparator")
	t.set_stylebox(
			"separator",
			"VSeparatorButtonGroup",
			_sb_line(p["border_subtle"], 1, true)
	)
	t.set_type_variation("PopupProgressBar", "ProgressBar")
	t.set_stylebox(
			"background",
			"PopupProgressBar",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					999,
					2,
					2,
					2,
					2
			)
	)
	t.set_stylebox(
			"fill",
			"PopupProgressBar",
			_sb_flat(
					p["accent"],
					Color.TRANSPARENT,
					0,
					999,
					2,
					2,
					2,
					2
			)
	)

	# TreeSecondary, TreeTable, TreeLineEdit, ItemListSecondary, ScrollContainerSecondary
	t.set_type_variation("TreeSecondary", "Tree")
	t.set_stylebox("panel", "TreeSecondary", e_sec_panel)
	t.set_stylebox(
			"title_button_normal",
			"TreeSecondary",
			e_tree_title_n
	)
	t.set_stylebox(
			"title_button_hover",
			"TreeSecondary",
			e_tree_title_h
	)
	t.set_stylebox(
			"title_button_pressed",
			"TreeSecondary",
			e_tree_title_p
	)

	t.set_type_variation("TreeTable", "Tree")
	t.set_stylebox("panel", "TreeTable", e_sec_panel)
	t.set_stylebox("hovered", "TreeTable", e_item_hov)
	t.set_stylebox("hovered_dimmed", "TreeTable", e_item_hov_dim)
	t.set_stylebox("selected", "TreeTable", e_item_sel)
	t.set_stylebox(
			"hovered_selected",
			"TreeTable",
			e_item_hov_sel
	)
	t.set_stylebox("cursor", "TreeTable", e_cursor)
	t.set_stylebox("cursor_unfocused", "TreeTable", e_cursor_u)
	t.set_stylebox("button_hover", "TreeTable", e_flat_hov)
	t.set_stylebox("button_pressed", "TreeTable", e_flat_pr)
	t.set_stylebox("custom_button_hover", "TreeTable", e_btn_hov)
	t.set_stylebox(
			"custom_button_pressed",
			"TreeTable",
			e_btn_pr
	)
	t.set_stylebox(
			"title_button_normal",
			"TreeTable",
			e_tree_title_n
	)
	t.set_stylebox(
			"title_button_hover",
			"TreeTable",
			e_tree_title_h
	)
	t.set_stylebox(
			"title_button_pressed",
			"TreeTable",
			e_tree_title_p
	)

	t.set_type_variation("TreeLineEdit", "LineEdit")
	t.set_stylebox("normal", "TreeLineEdit", e_inp_norm)
	t.set_stylebox("focus", "TreeLineEdit", e_inp_foc)

	t.set_type_variation("ItemListSecondary", "ItemList")
	t.set_stylebox("panel", "ItemListSecondary", e_sec_panel)
	t.set_type_variation(
			"ScrollContainerSecondary",
			"ScrollContainer"
	)
	t.set_stylebox(
			"panel",
			"ScrollContainerSecondary",
			e_sec_panel
	)

	# Inspector, Debugger, Help, Dialogs, Animation, Graph, ProjectManager
	t.set_stylebox("panel", "EditorInspector", e_sec_panel)
	t.set_type_variation(
			"EditorInspectorForeground",
			"EditorInspector"
	)
	t.set_stylebox(
			"panel",
			"EditorInspectorForeground",
			e_fg_panel
	)
	t.set_stylebox(
			"panel",
			"EditorInspectorContainer",
			e_sec_panel
	)
	t.set_stylebox(
			"panel",
			"EditorDebuggerInspector",
			e_sec_panel
	)

	t.set_type_variation("EditorInspectorButton", "Button")
	for st_pair in [
		["normal", e_btn_norm],
		["normal_mirrored", e_btn_norm],
		["hover", e_btn_hov],
		["hover_mirrored", e_btn_hov],
		["pressed", e_btn_pr],
		["pressed_mirrored", e_btn_pr],
		["hover_pressed", e_btn_pr],
		["hover_pressed_mirrored", e_btn_pr],
		["disabled", e_btn_dis],
		["disabled_mirrored", e_btn_dis],
	]:
		t.set_stylebox(
				st_pair[0],
				"EditorInspectorButton",
				st_pair[1]
		)

	t.set_type_variation(
			"EditorInspectorFlatButton",
			"FlatButton"
	)
	t.set_stylebox(
			"normal",
			"EditorInspectorFlatButton",
			e_flat_empty
	)
	t.set_stylebox(
			"hover",
			"EditorInspectorFlatButton",
			e_flat_hov
	)
	t.set_stylebox(
			"pressed",
			"EditorInspectorFlatButton",
			e_flat_pr
	)
	t.set_stylebox(
			"hover_pressed",
			"EditorInspectorFlatButton",
			e_flat_pr
	)
	t.set_stylebox(
			"disabled",
			"EditorInspectorFlatButton",
			e_flat_empty
	)
	t.set_type_variation("InspectorActionButton", "Button")

	t.set_stylebox(
			"bg_group_note",
			"EditorProperty",
			_sb_flat(
					p["surface_3"],
					p["border_subtle"],
					1,
					4,
					6,
					4,
					6,
					4
			)
	)

	for dlg_t in [
		"EditorAbout",
		"EditorSettingsDialog",
		"ProjectExportDialog",
		"ProjectSettingsEditor",
		"SceneImportSettingsDialog",
		"ThemeItemEditorDialog",
	]:
		t.set_stylebox("panel", dlg_t, e_dialog_panel)

	t.set_stylebox("background", "EditorHelp", e_fg_panel)
	for hb in [
		"EditorHelpBitContent",
		"EditorHelpBitTitle",
		"EditorHelpBitTooltipContent",
		"EditorHelpBitTooltipTitle",
	]:
		t.set_stylebox(
				"normal",
				hb,
				_sb_flat(
						p["surface_2"],
						Color.TRANSPARENT,
						0,
						4,
						6,
						4,
						6,
						4
				)
		)

	t.set_type_variation("AnimationTrackPanel", "PanelContainer")
	t.set_stylebox("panel", "AnimationTrackPanel", e_sec_panel)
	t.set_stylebox(
			"odd",
			"AnimationTrackEdit",
			_sb_flat(
					p["surface_2"] * Color(1, 1, 1, 0.5),
					Color.TRANSPARENT,
					0,
					0,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"hover",
			"AnimationTrackEdit",
			_sb_flat(
					p["surface_hover"],
					Color.TRANSPARENT,
					0,
					0,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"focus",
			"AnimationTrackEdit",
			_sb_focus(p["accent_focus"], 2, 0.0)
	)
	t.set_stylebox(
			"header",
			"AnimationTrackEditGroup",
			_sb_flat(
					p["surface_3"],
					p["border_subtle"],
					1,
					0,
					6,
					3,
					6,
					3
			)
	)
	t.set_stylebox(
			"hover",
			"AnimationTrackEditGroup",
			_sb_flat(
					p["surface_hover"],
					p["border_subtle"],
					1,
					0,
					6,
					3,
					6,
					3
			)
	)
	t.set_stylebox(
			"time_available",
			"AnimationTimelineEdit",
			_sb_flat(
					p["surface_2"],
					Color.TRANSPARENT,
					0,
					0,
					0,
					0,
					0,
					0
			)
	)
	t.set_stylebox(
			"time_unavailable",
			"AnimationTimelineEdit",
			_sb_flat(
					p["canvas"],
					Color.TRANSPARENT,
					0,
					0,
					0,
					0,
					0,
					0
			)
	)

	t.set_stylebox("panel", "GraphBlendSpace", e_sec_panel)
	t.set_stylebox("panel", "GraphStateMachine", e_sec_panel)
	t.set_stylebox(
			"error_panel",
			"GraphStateMachine",
			_sb_flat(
					p["danger"] * Color(1, 1, 1, 0.18),
					p["danger"],
					1,
					6,
					8,
					6,
					8,
					6
			)
	)
	t.set_stylebox(
			"node_frame",
			"GraphStateMachine",
			_sb_flat(
					p["surface_3"],
					p["border_default"],
					1,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_stylebox(
			"node_frame_selected",
			"GraphStateMachine",
			_sb_flat(
					p["surface_3"],
					p["accent"],
					2,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_stylebox(
			"node_frame_playing",
			"GraphStateMachine",
			_sb_flat(
					p["accent_subtle"],
					p["accent"],
					2,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_stylebox(
			"node_frame_start",
			"GraphStateMachine",
			_sb_flat(
					p["success"] * Color(1, 1, 1, 0.2),
					p["success"],
					1,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_stylebox(
			"node_frame_end",
			"GraphStateMachine",
			_sb_flat(
					p["danger"] * Color(1, 1, 1, 0.2),
					p["danger"],
					1,
					6,
					10,
					6,
					10,
					6
			)
	)
	t.set_stylebox("expand_panel", "TileSetEditor", e_sec_panel)
	t.set_stylebox(
			"label_style",
			"VShaderEditor",
			_sb_flat(
					p["surface_3"],
					p["border_subtle"],
					1,
					4,
					6,
					3,
					6,
					3
			)
	)
	t.set_stylebox(
			"panel_container",
			"ProjectManager",
			e_fg_panel
	)
	t.set_stylebox("project_list", "ProjectManager", e_sec_panel)
	t.set_stylebox(
			"quick_settings_panel",
			"ProjectManager",
			e_fg_panel
	)
	t.set_stylebox("hovered", "ProjectList", e_item_hov)
	t.set_stylebox("selected", "ProjectList", e_item_sel)
	t.set_stylebox(
			"hover_pressed",
			"ProjectList",
			e_item_hov_sel
	)
	t.set_stylebox("focus", "ProjectList", e_cursor)

	t.set_stylebox(
			"bg",
			"EditorInspectorCategory",
			_sb_flat(
					p["surface_3"],
					p["border_subtle"],
					1,
					5,
					8,
					5,
					8,
					5
			)
	)
	t.set_color(
			"font_color",
			"EditorInspectorCategory",
			p["text_primary"]
	)
	t.set_color(
			"font_color",
			"EditorInspectorSection",
			p["text_primary"]
	)
	t.set_color(
			"font_disabled_color",
			"EditorInspectorSection",
			p["text_disabled"]
	)
	t.set_stylebox(
			"indent_box",
			"EditorInspectorSection",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					5,
					6,
					4,
					6,
					4
			)
	)

	t.set_stylebox("bg", "EditorProperty", _sb_empty(4, 2, 4, 2))
	t.set_stylebox(
			"bg_selected",
			"EditorProperty",
			_sb_flat(
					p["accent_subtle"],
					Color.TRANSPARENT,
					0,
					4,
					4,
					2,
					4,
					2
			)
	)
	t.set_stylebox(
			"child_bg",
			"EditorProperty",
			_sb_flat(
					p["surface_2"],
					p["border_subtle"],
					1,
					5,
					6,
					4,
					6,
					4
			)
	)
	t.set_color(
			"property_color",
			"EditorProperty",
			p["text_secondary"]
	)
	t.set_color("warning_color", "EditorProperty", p["warning"])

	t.set_stylebox(
			"label_bg",
			"EditorSpinSlider",
			_sb_flat(
					p["surface_3"],
					Color.TRANSPARENT,
					0,
					4,
					6,
					2,
					6,
					2
			)
	)

	t.set_type_variation("MainScreenButton", "Button")
	t.set_stylebox(
			"normal",
			"MainScreenButton",
			_sb_empty(10, 5, 10, 5)
	)
	t.set_stylebox(
			"hover",
			"MainScreenButton",
			_sb_flat(
					p["surface_hover"],
					Color.TRANSPARENT,
					0,
					6,
					10,
					5,
					10,
					5
			)
	)
	t.set_stylebox(
			"pressed",
			"MainScreenButton",
			_sb_flat(
					p["accent_subtle"],
					p["accent"],
					1,
					6,
					10,
					5,
					10,
					5
			)
	)
	t.set_color(
			"font_color",
			"MainScreenButton",
			p["text_secondary"]
	)
	t.set_color(
			"font_hover_color",
			"MainScreenButton",
			p["text_primary"]
	)
	t.set_color(
			"font_pressed_color",
			"MainScreenButton",
			p["accent"]
	)
	t.set_color(
			"icon_normal_color",
			"MainScreenButton",
			p["text_secondary"]
	)
	t.set_color(
			"icon_hover_color",
			"MainScreenButton",
			p["text_primary"]
	)
	t.set_color(
			"icon_pressed_color",
			"MainScreenButton",
			p["accent"]
	)
	t.set_font("font", "MainScreenButton", f_semi)

	t.set_type_variation("BottomPanelButton", "Button")
	t.set_stylebox(
			"normal",
			"BottomPanelButton",
			_sb_empty(10, 4, 10, 4)
	)
	t.set_stylebox(
			"hover",
			"BottomPanelButton",
			_sb_flat(
					p["surface_hover"],
					Color.TRANSPARENT,
					0,
					5,
					10,
					4,
					10,
					4
			)
	)
	t.set_stylebox(
			"pressed",
			"BottomPanelButton",
			_sb_flat(
					p["accent_subtle"],
					Color.TRANSPARENT,
					0,
					5,
					10,
					4,
					10,
					4
			)
	)
	t.set_stylebox(
			"hover_pressed",
			"BottomPanelButton",
			_sb_flat(
					p["accent_subtle_hover"],
					Color.TRANSPARENT,
					0,
					5,
					10,
					4,
					10,
					4
			)
	)
	t.set_color(
			"font_color",
			"BottomPanelButton",
			p["text_secondary"]
	)
	t.set_color(
			"font_hover_color",
			"BottomPanelButton",
			p["text_primary"]
	)
	t.set_color(
			"font_pressed_color",
			"BottomPanelButton",
			p["accent"]
	)
	t.set_color(
			"font_hover_pressed_color",
			"BottomPanelButton",
			p["accent"]
	)
	t.set_color(
			"font_disabled_color",
			"BottomPanelButton",
			p["text_disabled"]
	)

	#EditorFonts (multilingual Inter + Noto Sans SC + JetBrains Mono; sizes left to Godot's native EDSCALE)
	t.set_font("main", "EditorFonts", f_reg)
	t.set_font("main_bold", "EditorFonts", f_bold)
	t.set_font("main_msdf", "EditorFonts", f_reg)
	t.set_font("title", "EditorFonts", f_semi)
	t.set_font("doc", "EditorFonts", f_reg)
	t.set_font("doc_bold", "EditorFonts", f_bold)
	t.set_font("doc_italic", "EditorFonts", f_ita)
	t.set_font("doc_source", "EditorFonts", f_mono)
	t.set_font("source", "EditorFonts", f_mono)
	t.set_font("status_source", "EditorFonts", f_mono)
	t.set_font("output_source", "EditorFonts", f_mono)
	t.set_font("expression", "EditorFonts", f_mono)

	return t
