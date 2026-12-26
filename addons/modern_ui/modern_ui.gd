class_name ModernUI
extends Object
## Runtime helper for loading and switching between modern ui Dark and Light themes.

enum Variant {
	DARK,
	LIGHT,
}

const DARK_PATH := "res://addons/modern_ui/themes/modern_ui_dark.tres"
const LIGHT_PATH := "res://addons/modern_ui/themes/modern_ui_light.tres"
const EDITOR_DARK_PATH := "res://addons/modern_ui/themes/modern_ui_editor_dark.tres"
const EDITOR_LIGHT_PATH := "res://addons/modern_ui/themes/modern_ui_editor_light.tres"


static func get_dark_theme() -> Theme:
	return ResourceLoader.load(DARK_PATH) as Theme


static func get_light_theme() -> Theme:
	return ResourceLoader.load(LIGHT_PATH) as Theme


static func get_editor_dark_theme() -> Theme:
	return ResourceLoader.load(EDITOR_DARK_PATH) as Theme


static func get_editor_light_theme() -> Theme:
	return ResourceLoader.load(EDITOR_LIGHT_PATH) as Theme


static func get_theme(variant: Variant) -> Theme:
	return (
			get_dark_theme() if variant == Variant.DARK
			else get_light_theme()
	)


static func apply_dark(target: Control) -> void:
	if target:
		target.theme = get_dark_theme()


static func apply_light(target: Control) -> void:
	if target:
		target.theme = get_light_theme()


static func toggle(target: Control) -> Variant:
	if target == null:
		return Variant.DARK
	var is_light := (
			target.theme != null
			and target.theme.resource_path == LIGHT_PATH
	)
	if is_light:
		apply_dark(target)
		return Variant.DARK
	apply_light(target)
	return Variant.LIGHT
