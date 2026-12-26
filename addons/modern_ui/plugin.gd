@tool
extends EditorPlugin

const MENU_APPLY_DARK := "modern ui: Apply Dark Theme to Project"
const MENU_APPLY_LIGHT := "modern ui: Apply Light Theme to Project"
const MENU_APPLY_EDITOR_DARK := "modern ui: Apply Editor Dark Theme"
const MENU_APPLY_EDITOR_LIGHT := "modern ui: Apply Editor Light Theme"
const MENU_RESET_EDITOR := "modern ui: Reset Editor Theme to Default"
const DARK_THEME_PATH := "res://addons/modern_ui/themes/modern_ui_dark.tres"
const LIGHT_THEME_PATH := "res://addons/modern_ui/themes/modern_ui_light.tres"
const EDITOR_DARK_THEME_PATH := "res://addons/modern_ui/themes/modern_ui_editor_dark.tres"
const EDITOR_LIGHT_THEME_PATH := "res://addons/modern_ui/themes/modern_ui_editor_light.tres"


func _enter_tree() -> void:
	add_tool_menu_item(MENU_APPLY_DARK, _apply_dark_theme)
	add_tool_menu_item(MENU_APPLY_LIGHT, _apply_light_theme)
	add_tool_menu_item(MENU_APPLY_EDITOR_DARK, _apply_editor_dark_theme)
	add_tool_menu_item(MENU_APPLY_EDITOR_LIGHT, _apply_editor_light_theme)
	add_tool_menu_item(MENU_RESET_EDITOR, _reset_editor_theme)


func _exit_tree() -> void:
	remove_tool_menu_item(MENU_APPLY_DARK)
	remove_tool_menu_item(MENU_APPLY_LIGHT)
	remove_tool_menu_item(MENU_APPLY_EDITOR_DARK)
	remove_tool_menu_item(MENU_APPLY_EDITOR_LIGHT)
	remove_tool_menu_item(MENU_RESET_EDITOR)


func _apply_dark_theme() -> void:
	ProjectSettings.set_setting(
			"gui/theme/custom",
			DARK_THEME_PATH
	)
	ProjectSettings.save()
	print("[modern ui] Applied Dark theme to Project Settings.")


func _apply_light_theme() -> void:
	ProjectSettings.set_setting(
			"gui/theme/custom",
			LIGHT_THEME_PATH
	)
	ProjectSettings.save()
	print("[modern ui] Applied Light theme to Project Settings.")


func _apply_editor_dark_theme() -> void:
	var es := get_editor_interface().get_editor_settings()
	es.set_setting("interface/theme/color_preset", "Custom")
	es.set_setting("interface/theme/base_color", Color("#161922"))
	es.set_setting("interface/theme/accent_color", Color("#5B8DEF"))
	es.set_setting("interface/theme/contrast", 0.25)
	es.set_setting("interface/theme/corner_radius", 6)
	es.set_setting("interface/theme/border_size", 1)
	es.set_setting(
			"interface/theme/custom_theme",
			EDITOR_DARK_THEME_PATH
	)
	es.set_setting("text_editor/theme/color_theme", "Default")
	print("[modern ui] Applied Editor Dark theme.")


func _apply_editor_light_theme() -> void:
	var es := get_editor_interface().get_editor_settings()
	es.set_setting("interface/theme/color_preset", "Custom")
	es.set_setting("interface/theme/base_color", Color("#F4F6FA"))
	es.set_setting("interface/theme/accent_color", Color("#3B6FE0"))
	es.set_setting("interface/theme/contrast", 0.15)
	es.set_setting("interface/theme/corner_radius", 6)
	es.set_setting("interface/theme/border_size", 1)
	es.set_setting(
			"interface/theme/custom_theme",
			EDITOR_LIGHT_THEME_PATH
	)
	es.set_setting("text_editor/theme/color_theme", "Custom")
	var light_hl := {
		"background_color": Color("#F8FAFC"),
		"text_color": Color("#1E2433"),
		"symbol_color": Color("#3B475E"),
		"keyword_color": Color("#C62848"),
		"control_flow_keyword_color": Color("#9A27B0"),
		"base_type_color": Color("#0F7A52"),
		"engine_type_color": Color("#0B6E7D"),
		"user_type_color": Color("#1D5BB8"),
		"comment_color": Color("#7A869E"),
		"doc_comment_color": Color("#5C6B85"),
		"string_color": Color("#B45309"),
		"number_color": Color("#0D6EFD"),
		"function_color": Color("#5B3CC4"),
		"member_variable_color": Color("#2563EB"),
		"line_number_color": Color("#8591A8"),
		"caret_color": Color("#3B6FE0"),
		"current_line_color": Color("#3B6FE012"),
		"selection_color": Color("#3B6FE033"),
		"word_highlighted_color": Color("#3B6FE022"),
		"gdscript/annotation_color": Color("#C2410C"),
		"gdscript/node_path_color": Color("#15803D"),
		"gdscript/node_reference_color": Color("#0F766E"),
		"gdscript/global_function_color": Color("#4F46E5"),
	}
	for key in light_hl:
		es.set_setting("text_editor/theme/highlighting/" + key, light_hl[key])
	print("[modern ui] Applied Editor Light theme.")


func _reset_editor_theme() -> void:
	var es := get_editor_interface().get_editor_settings()
	es.set_setting("interface/theme/custom_theme", "")
	es.set_setting("interface/theme/color_preset", "Default")
	es.set_setting("text_editor/theme/color_theme", "Default")
	print("[modern ui] Reset Editor theme to Default.")
