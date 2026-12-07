extends Control

@onready var main_panel: PanelContainer = $CenterContainer/MainPanel
@onready var settings_panel: PanelContainer = $CenterContainer/SettingsPanel
@onready var continue_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/ContinueButton
@onready var skill_tree_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/SkillTreeButton
@onready var equipment_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/EquipmentButton
@onready var volume_slider: HSlider = $CenterContainer/SettingsPanel/MarginContainer/VBoxContainer/VolumeSlider

func _ready() -> void:
	_apply_ui_style()
	settings_panel.hide()
	continue_button.disabled = not GameSession.has_campaign_checkpoint()
	volume_slider.value = AudioServer.get_bus_volume_linear(0) * 100.0

func _apply_ui_style() -> void:
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.035, 0.043, 0.060, 0.96)
	panel_style.border_color = Color(0.48, 0.43, 0.31, 0.95)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 28
	panel_style.content_margin_right = 28
	panel_style.content_margin_top = 24
	panel_style.content_margin_bottom = 24
	$CenterContainer/MainPanel.add_theme_stylebox_override("panel", panel_style)
	$CenterContainer/SettingsPanel.add_theme_stylebox_override("panel", panel_style)

	for button in [new_game_button, continue_button, skill_tree_button, equipment_button, settings_button, quit_button, back_button]:
		_style_button(button)

func _style_button(button: Button) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.10, 0.12, 0.15, 1.0)
	normal.border_color = Color(0.45, 0.40, 0.29, 1.0)
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(7)
	normal.content_margin_top = 12
	normal.content_margin_bottom = 12
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color(0.16, 0.19, 0.21, 1.0)
	hover.border_color = Color(0.67, 0.59, 0.39, 1.0)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color(0.055, 0.07, 0.085, 1.0)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", Color(0.87, 0.85, 0.78))
	button.add_theme_color_override("font_hover_color", Color(0.96, 0.91, 0.75))
	button.add_theme_font_size_override("font_size", 22)

@onready var new_game_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/NewGameButton
@onready var settings_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/SettingsButton
@onready var quit_button: Button = $CenterContainer/MainPanel/MarginContainer/VBoxContainer/QuitButton
@onready var back_button: Button = $CenterContainer/SettingsPanel/MarginContainer/VBoxContainer/BackButton

func _on_new_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/party_select.tscn")

func _on_continue_button_pressed() -> void:
	if not GameSession.continue_campaign():
		continue_button.disabled = true

func _on_skill_tree_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/skill_tree.tscn")

func _on_equipment_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/equipment.tscn")

func _on_settings_button_pressed() -> void:
	main_panel.hide()
	settings_panel.show()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_back_button_pressed() -> void:
	settings_panel.hide()
	main_panel.show()

func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, clampf(value / 100.0, 0.0, 1.0))
