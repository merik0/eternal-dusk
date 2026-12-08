extends Area3D

const QUEST_STARTED := "ash_pass_waystone_task_started"
const QUEST_COMPLETE := "ash_pass_waystone_task_complete"
const INSCRIPTION_FOUND := "ash_pass_ancient_inscription_found"

var player_nearby := false
var interact_button: Button

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	var ui_layer := get_parent().get_node_or_null("CanvasLayer") as CanvasLayer
	if ui_layer == null:
		push_warning("Waystone Keeper could not find the world UI layer.")
		return
	interact_button = Button.new()
	interact_button.name = "WaystoneInteractButton"
	interact_button.text = "KONUŞ  •  E"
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

func _unhandled_input(event: InputEvent) -> void:
	if player_nearby and event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_E:
		_interact()
		get_viewport().set_input_as_handled()

func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = true
		if is_instance_valid(interact_button):
			interact_button.visible = true

func _on_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = false
		if is_instance_valid(interact_button):
			interact_button.visible = false

func _interact() -> void:
	if not player_nearby:
		return
	var world := get_parent()
	var hint: Label = world.get_node_or_null("CanvasLayer/Hint")
	if not bool(GameSession.story_flags.get(QUEST_STARTED, false)):
		GameSession.set_story_flag(QUEST_STARTED)
		if hint != null:
			hint.text = "Yol Bekçisi: 'Külün altındaki yazıtı bul. Bu geçidin neden sustuğunu öğrenmeliyiz.'"
	elif bool(GameSession.story_flags.get(INSCRIPTION_FOUND, false)):
		GameSession.set_story_flag(QUEST_COMPLETE)
		if hint != null:
			hint.text = "Yol Bekçisi: 'Yazıtı buldun. İlerideki karanlıkta bir şey kıpırdıyor. Hazırlan.'"
	else:
		if hint != null:
			hint.text = "Yol Bekçisi: 'Kadim Yazıt'ı geçidin kuzeyinde ara."
	if world != null and world.has_method("refresh_quest_objective"):
		world.refresh_quest_objective()
