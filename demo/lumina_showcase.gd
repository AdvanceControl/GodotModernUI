extends Control

const DARK_BG_COLOR := Color("#0F1117")
const LIGHT_BG_COLOR := Color("#F4F6FA")

var _is_dark := true
var _is_rtl := false

@onready var _bg_rect: ColorRect = %BgRect
@onready var _mode_button: Button = %ModeButton
@onready var _rtl_button: Button = %RtlButton
@onready var _progress_bar: ProgressBar = %DemoProgressBar
@onready var _code_edit: CodeEdit = %CodeEdit
@onready var _tree: Tree = %DemoTree
@onready var _graph_edit: GraphEdit = %GraphEdit
@onready var _file_dialog: FileDialog = %FileDialog
@onready var _accept_dialog: AcceptDialog = %AcceptDialog


func _ready() -> void:
	_setup_code_edit()
	_setup_tree()
	_setup_graph_edit()


func _setup_code_edit() -> void:
	_code_edit.set_line_as_breakpoint(1, true)
	_code_edit.set_line_as_bookmarked(3, true)


func _setup_tree() -> void:
	_tree.set_column_title(0, "Node / Control")
	_tree.set_column_title(1, "Status")
	var root_item := _tree.create_item()
	root_item.set_text(0, "modern ui")
	root_item.set_text(1, "v1.1.0")
	var rows := [
		["Dark Palette", "Ready"],
		["Light Palette", "Ready"],
		["RTL Mirrored Icons", "Complete"],
		["Native Theme Sounds", "13 SFX"],
		["Multilingual Fonts", "OFL 1.1"],
	]
	for pair in rows:
		var item := _tree.create_item(root_item)
		item.set_cell_mode(0, TreeItem.CELL_MODE_CHECK)
		item.set_checked(0, true)
		item.set_editable(0, true)
		item.set_text(0, pair[0])
		item.set_text(1, pair[1])


func _setup_graph_edit() -> void:
	_graph_edit.connect_node(&"PaletteSource", 0, &"ThemeOutput", 0)


func _apply_variant(dark: bool) -> void:
	_is_dark = dark
	theme = (
			ModernUI.get_dark_theme() if dark
			else ModernUI.get_light_theme()
	)
	_bg_rect.color = DARK_BG_COLOR if dark else LIGHT_BG_COLOR
	_mode_button.text = "Switch to Light" if dark else "Switch to Dark"


func _on_mode_button_pressed() -> void:
	_apply_variant(not _is_dark)


func _on_rtl_button_pressed() -> void:
	_is_rtl = not _is_rtl
	layout_direction = (
			Control.LAYOUT_DIRECTION_RTL if _is_rtl
			else Control.LAYOUT_DIRECTION_LTR
	)
	_rtl_button.text = (
			"Layout: RTL (Mirrored)" if _is_rtl
			else "Layout: LTR"
	)


func _on_demo_slider_value_changed(value: float) -> void:
	_progress_bar.value = value


func _on_open_file_dialog_pressed() -> void:
	_file_dialog.popup_centered()


func _on_open_accept_dialog_pressed() -> void:
	_accept_dialog.popup_centered()
