extends Area3D

const QUEST_STARTED := "ash_pass_waystone_task_started"
const QUEST_COMPLETE := "ash_pass_waystone_task_complete"
const INSCRIPTION_FOUND := "ash_pass_ancient_inscription_found"

var player_nearby := false
var interact_button: Button
var dialogue_panel: PanelContainer
var dialogue_label: Label


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	var ui_layer := get_parent().get_node_or_null("CanvasLayer") as CanvasLayer
	if ui_layer == null:
		push_warning("Waystone Keeper could not find the world UI layer.")
		return
	_build_interaction_button(ui_layer)
	_build_dialogue_panel(ui_layer)


func _build_interaction_button(ui_layer: CanvasLayer) -> void:
	interact_button = Button.new()
	interact_button.name = "WaystoneInteractButton"
	interact_button.text = "KONUŞ"
	interact_button.custom_minimum_size = Vector2(190, 58)
	interact_button.anchor_left = 1.0
	interact_button.anchor_top = 1.0
	interact_button.anchor_right = 1.0
	interact_button.anchor_bottom = 1.0
	interact_button.offset_left = -220
	interact_button.offset_top = -100
	interact_button.offset_right = -24
	interact_button.offset_bottom = -30
	interact_button.visible = false
	ui_layer.add_child(interact_button)
	interact_button.pressed.connect(_interact)


func _build_dialogue_panel(ui_layer: CanvasLayer) -> void:
	dialogue_panel = PanelContainer.new()
	dialogue_panel.name = "WaystoneDialoguePanel"
	dialogue_panel.anchor_left = 0.08
	dialogue_panel.anchor_top = 1.0
	dialogue_panel.anchor_right = 0.92
	dialogue_panel.anchor_bottom = 1.0
	dialogue_panel.offset_top = -220
	dialogue_panel.offset_bottom = -24
	dialogue_panel.visible = false
	dialogue_panel.z_index = 20
	ui_layer.add_child(dialogue_panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	dialogue_panel.add_child(layout)

	dialogue_label = Label.new()
	dialogue_label.name = "DialogueText"
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.custom_minimum_size = Vector2(0, 92)
	dialogue_label.add_theme_font_size_override("font_size", 20)
	layout.add_child(dialogue_label)

	var close_button := Button.new()
	close_button.name = "CloseDialogueButton"
	close_button.text = "KAPAT"
	close_button.custom_minimum_size = Vector2(0, 54)
	layout.add_child(close_button)
	close_button.pressed.connect(_close_dialogue)


func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = true
		if is_instance_valid(interact_button) and not dialogue_panel.visible:
			interact_button.visible = true


func _on_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = false
		if is_instance_valid(interact_button):
			interact_button.visible = false
		if is_instance_valid(dialogue_panel):
			dialogue_panel.visible = false


func _interact() -> void:
	if not player_nearby or dialogue_panel.visible:
		return
	var world := get_parent()
	var game_session: Variant = get_node_or_null("/root/GameSession")
	if game_session == null:
		push_error("Waystone Keeper could not find /root/GameSession.")
		return
	var dialogue := ""
	if not bool(game_session.story_flags.get(QUEST_STARTED, false)):
		game_session.set_story_flag(QUEST_STARTED)
		dialogue = "Yol Bekçisi\n\nKülün altındaki yazıtı bul. Bu geçidin neden sustuğunu öğrenmeliyiz."
	elif bool(game_session.story_flags.get(INSCRIPTION_FOUND, false)) and not bool(game_session.story_flags.get(QUEST_COMPLETE, false)):
		game_session.set_story_flag(QUEST_COMPLETE)
		dialogue = "Yol Bekçisi\n\nYazıtı buldun. İlerideki karanlıkta bir şey kıpırdıyor. Hazırlan."
	elif bool(game_session.story_flags.get(QUEST_COMPLETE, false)):
		dialogue = "Yol Bekçisi\n\nİleride dikkatli ol. Geçidin sessizliği artık bozuldu."
	else:
		dialogue = "Yol Bekçisi\n\nKadim Yazıt'ı geçidin kuzeyinde ara."
	_show_dialogue(dialogue)
	if world != null and world.has_method("refresh_quest_objective"):
		world.refresh_quest_objective()

func _show_dialogue(message: String) -> void:
	if not is_instance_valid(dialogue_panel) or not is_instance_valid(dialogue_label):
		return
	dialogue_label.text = message
	dialogue_panel.visible = true
	if is_instance_valid(interact_button):
		interact_button.visible = false


func _close_dialogue() -> void:
	if is_instance_valid(dialogue_panel):
		dialogue_panel.visible = false
	if player_nearby and is_instance_valid(interact_button):
		interact_button.visible = true
