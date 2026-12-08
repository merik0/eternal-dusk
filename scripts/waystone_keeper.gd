extends Area3D

const QUEST_STARTED := "ash_pass_waystone_task_started"
const QUEST_COMPLETE := "ash_pass_waystone_task_complete"
const INSCRIPTION_FOUND := "ash_pass_ancient_inscription_found"

var player_nearby := false
var interact_button: Button

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	var layer := CanvasLayer.new()
	layer.name = "WaystoneInteractionUI"
	get_tree().root.add_child.call_deferred(layer)
	interact_button = Button.new()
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
	layer.add_child(interact_button)
	interact_button.pressed.connect(_interact)

func _exit_tree() -> void:
	var layer := get_tree().root.get_node_or_null("WaystoneInteractionUI")
	if layer != null:
		layer.queue_free()

func _process(_delta: float) -> void:
	if player_nearby and Input.is_key_pressed(KEY_E) and not Input.is_action_just_pressed("ui_accept"):
		if Input.is_key_label_pressed(KEY_E):
			_interact()

func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = true
		interact_button.visible = true

func _on_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		player_nearby = false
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
