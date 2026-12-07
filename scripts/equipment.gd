extends Control

var hero_select: OptionButton
var inventory_list: VBoxContainer
var status_label: Label
var selected_hero_id := "kael"

func _ready() -> void:
	_build_screen()
	_refresh()

func _build_screen() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.018, 0.025, 0.041, 1.0)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 20)
	margin.add_theme_constant_override("margin_right", 20)
	margin.add_theme_constant_override("margin_top", 18)
	margin.add_theme_constant_override("margin_bottom", 18)
	add_child(margin)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 10)
	margin.add_child(layout)
	var title := Label.new()
	title.text = "EKİPMAN VE ENVANTER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 24)
	layout.add_child(title)
	hero_select = OptionButton.new()
	for hero in GameSession.HEROES:
		hero_select.add_item(String(hero["name"]))
		hero_select.set_item_metadata(hero_select.item_count - 1, String(hero["id"]))
	hero_select.item_selected.connect(_on_hero_selected)
	layout.add_child(hero_select)
	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(status_label)
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(scroll)
	inventory_list = VBoxContainer.new()
	inventory_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inventory_list.add_theme_constant_override("separation", 8)
	scroll.add_child(inventory_list)
	var back := Button.new()
	back.text = "GERİ"
	back.custom_minimum_size.y = 48
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	layout.add_child(back)

func _on_hero_selected(index: int) -> void:
	selected_hero_id = String(hero_select.get_item_metadata(index))
	_refresh()

func _refresh() -> void:
	if not is_instance_valid(inventory_list):
		return
	for child in inventory_list.get_children():
		child.queue_free()
	var slots: Dictionary = GameSession.get_equipped_items(selected_hero_id)
	var stats: Dictionary = GameSession.get_equipment_stats(selected_hero_id)
	status_label.text = "Saldırı +%d  •  Savunma +%d\nKor: %d  •  Yankı Kristali: %d" % [stats["attack"], stats["defense"], GameSession.currencies["soluk_akce"], GameSession.currencies["yanki_kristali"]]
	for slot in ["weapon","armor","accessory_1","accessory_2"]:
		var item_id := String(slots.get(slot, ""))
		var slot_label := Label.new()
		slot_label.text = "%s: %s" % [slot.to_upper(), String(GameSession.EQUIPMENT[item_id]["name"]) if not item_id.is_empty() else "Boş"]
		inventory_list.add_child(slot_label)
		var unequip := Button.new()
		unequip.text = "Bu yuvayı boşalt"
		unequip.disabled = item_id.is_empty()
		unequip.pressed.connect(func(): _unequip(slot))
		inventory_list.add_child(unequip)
		inventory_list.add_child(HSeparator.new())
	var inventory_title := Label.new()
	inventory_title.text = "ÇANTADAKİ EKİPMANLAR"
	inventory_title.add_theme_font_size_override("font_size", 18)
	inventory_list.add_child(inventory_title)
	for item_id in GameSession.get_inventory():
		var item: Dictionary = GameSession.EQUIPMENT[item_id]
		var row := VBoxContainer.new()
		var name_label := Label.new()
		name_label.text = "%s  •  %s  •  Saldırı +%d / Savunma +%d" % [item["name"], item["rarity"], item["attack"], item["defense"]]
		name_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		row.add_child(name_label)
		var equip_row := HBoxContainer.new()
		var slot_names := ["weapon"] if item["type"] == "weapon" else (["armor"] if item["type"] == "armor" else ["accessory_1","accessory_2"])
		for slot in slot_names:
			var equip_button := Button.new()
			equip_button.text = "Tak: " + slot
			equip_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			equip_button.pressed.connect(func(): _equip(item_id, slot))
			equip_row.add_child(equip_button)
		row.add_child(equip_row)
		var upgrade := Button.new()
		var rank := int(GameSession.equipment_ranks.get(item_id, 0))
		upgrade.text = "Geliştir (%d/5) — %d Kor" % [rank, 250 + rank * 250]
		upgrade.disabled = rank >= 5
		upgrade.pressed.connect(func(): _upgrade(item_id))
		row.add_child(upgrade)
		inventory_list.add_child(row)
		inventory_list.add_child(HSeparator.new())

func _equip(item_id: String, slot: String) -> void:
	if GameSession.equip_item(selected_hero_id, item_id, slot):
		status_label.text = "Ekipman takıldı."
	else:
		status_label.text = "Bu kahraman bu ekipmanı kullanamıyor."
	_refresh()

func _unequip(slot: String) -> void:
	GameSession.unequip_item(selected_hero_id, slot)
	_refresh()

func _upgrade(item_id: String) -> void:
	if GameSession.upgrade_equipment(item_id):
		status_label.text = "Ekipman geliştirildi."
	else:
		status_label.text = "Yetersiz Kor veya Yankı Kristali."
	_refresh()
