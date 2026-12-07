extends Control

var hero_select: OptionButton
var points_label: Label
var status_label: Label
var nodes_container: VBoxContainer
var selected_hero_id := "kael"

func _ready() -> void:
	_build_screen()
	_refresh()

func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = Color(0.018, 0.025, 0.041, 1.0)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 22)
	margin.add_theme_constant_override("margin_right", 22)
	margin.add_theme_constant_override("margin_top", 20)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "KAHRAMAN YETENEK AĞACI"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 24)
	layout.add_child(title)

	hero_select = OptionButton.new()
	for hero in GameSession.HEROES:
		hero_select.add_item(String(hero["name"]))
		hero_select.set_item_metadata(hero_select.item_count - 1, String(hero["id"]))
	hero_select.item_selected.connect(_on_hero_selected)
	layout.add_child(hero_select)

	points_label = Label.new()
	points_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layout.add_child(points_label)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(status_label)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(scroll)

	nodes_container = VBoxContainer.new()
	nodes_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nodes_container.add_theme_constant_override("separation", 10)
	scroll.add_child(nodes_container)

	var back_button := Button.new()
	back_button.text = "GERİ"
	back_button.custom_minimum_size.y = 48
	back_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	layout.add_child(back_button)

func _on_hero_selected(index: int) -> void:
	selected_hero_id = String(hero_select.get_item_metadata(index))
	_refresh()

func _refresh() -> void:
	if not is_instance_valid(nodes_container):
		return
	for child in nodes_container.get_children():
		child.queue_free()
	var progress: Dictionary = GameSession.get_hero_progress(selected_hero_id)
	points_label.text = "SEVİYE %d  •  YETENEK PUANI %d" % [progress["level"], progress["skill_points"]]
	var bonuses: Dictionary = GameSession.get_hero_bonuses(selected_hero_id)
	status_label.text = "Aktif bonuslar — Saldırı +%d  |  Can +%d  |  İyileştirme +%d  |  Denge +%d%%" % [bonuses["attack_bonus"], bonuses["max_hp_bonus"], bonuses["healing_bonus"], bonuses["break_bonus"]]
	var tree: Array = GameSession.get_skill_tree(selected_hero_id)
	for node in tree:
		var row := VBoxContainer.new()
		row.add_theme_constant_override("separation", 3)
		var heading := Label.new()
		heading.text = "%s  •  %s" % [node["branch"], node["name"]]
		heading.add_theme_font_size_override("font_size", 18)
		row.add_child(heading)
		var description := Label.new()
		description.text = String(node["description"])
		description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		row.add_child(description)
		var skill_button := Button.new()
		var owned: bool = GameSession.unlocked_skills.get(selected_hero_id, []).has(String(node["id"]))
		var requirement := String(node["requires"])
		var prerequisite_met: bool = requirement.is_empty() or GameSession.unlocked_skills.get(selected_hero_id, []).has(requirement)
		skill_button.text = "AÇILDI" if owned else ("YETENEK PUANI YETERSİZ" if int(progress["skill_points"]) < int(node["cost"]) else ("ÖNCEKİ YETENEK GEREKLİ" if not prerequisite_met else "YETENEĞİ AÇ"))
		skill_button.disabled = owned or not prerequisite_met or int(progress["skill_points"]) < int(node["cost"])
		var skill_id := String(node["id"])
		skill_button.pressed.connect(func(): _unlock(skill_id))
		row.add_child(skill_button)
		nodes_container.add_child(row)
		nodes_container.add_child(HSeparator.new())

func _unlock(skill_id: String) -> void:
	if GameSession.unlock_skill(selected_hero_id, skill_id):
		status_label.text = "Yetenek açıldı. Bonuslar güncellendi."
	else:
		status_label.text = "Bu yetenek henüz açılamıyor."
	_refresh()
