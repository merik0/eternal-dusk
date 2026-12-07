extends Control

const CARD_SIZE := Vector2(300, 126)
var selected_ids: Array[String] = ["kael", "lyra", "soren"]
var hero_buttons: Dictionary = {}
var slots_label: Label
var status_label: Label
var start_button: Button

func _ready() -> void:
	_build_interface()
	_refresh()

func _build_interface() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var background := ColorRect.new()
	background.color = Color(0.018, 0.025, 0.041, 1.0)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "SAVAŞ EKİBİNİ SEÇ"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color(0.88, 0.83, 0.70))
	layout.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Altı kahramandan üçünü seç. İstediğin zaman kampta değiştirebilirsin."
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitle.add_theme_color_override("font_color", Color(0.70, 0.75, 0.78))
	layout.add_child(subtitle)

	slots_label = Label.new()
	slots_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	slots_label.add_theme_font_size_override("font_size", 18)
	layout.add_child(slots_label)

	var grid := GridContainer.new()
	grid.columns = 2
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 10)
	layout.add_child(grid)

	for hero in GameSession.HEROES:
		var card := Button.new()
		card.custom_minimum_size = CARD_SIZE
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card.toggle_mode = true
		var hero_id := String(hero["id"])
		var available := GameSession.is_hero_unlocked(hero_id)
		card.text = "%s\n%s  •  %s\n%s%s" % [hero["name"], hero["title"], hero["role"], hero["style"], "" if available else "\nKİLİTLİ — Hikâyede açılır"]
		card.disabled = not available
		card.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		card.add_theme_font_size_override("font_size", 15)
		card.pressed.connect(_on_hero_pressed.bind(hero["id"]))
		grid.add_child(card)
		hero_buttons[hero["id"]] = card

	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.add_theme_color_override("font_color", Color(0.78, 0.73, 0.60))
	layout.add_child(status_label)

	start_button = Button.new()
	start_button.text = "EKİBİ ONAYLA"
	start_button.custom_minimum_size = Vector2(0, 54)
	start_button.add_theme_font_size_override("font_size", 19)
	start_button.pressed.connect(_on_confirm_pressed)
	layout.add_child(start_button)

func _on_hero_pressed(hero_id: String) -> void:
	if not GameSession.is_hero_unlocked(hero_id):
		status_label.text = "Bu kahraman henüz ekibine katılmadı."
		return
	if selected_ids.has(hero_id):
		selected_ids.erase(hero_id)
	else:
		if selected_ids.size() >= 3:
			status_label.text = "Üç kişilik ekibin dolu. Önce bir kahramanı çıkar."
			_refresh_buttons()
			return
		selected_ids.append(hero_id)
	_refresh()

func _refresh() -> void:
	slots_label.text = "AKTİF EKİP  %s / 3" % selected_ids.size()
	status_label.text = "Savaşta kullanacağın üç kahramanı belirle."
	start_button.disabled = selected_ids.size() != 3
	_refresh_buttons()

func _refresh_buttons() -> void:
	for hero_id in hero_buttons:
		var card: Button = hero_buttons[hero_id]
		card.button_pressed = selected_ids.has(hero_id)
		card.disabled = not GameSession.is_hero_unlocked(String(hero_id))

func _on_confirm_pressed() -> void:
	GameSession.clear_campaign_checkpoint()
	GameSession.story_flags.clear()
	if not GameSession.set_party(selected_ids):
		status_label.text = "Üç farklı kahraman seçmelisin."
		return
	get_tree().change_scene_to_file("res://scenes/campaign_world.tscn")
