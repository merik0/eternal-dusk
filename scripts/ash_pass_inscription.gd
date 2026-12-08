extends Area3D

const FLAG := "ash_pass_ancient_inscription_found"

var player_nearby := false
var interact_button: Button


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	var ui_layer := get_parent().get_node_or_null("CanvasLayer") as CanvasLayer
	if ui_layer == null:
		push_warning("Ancient Inscription could not find the world UI layer.")
		return
	interact_button = Button.new()
	interact_button.name = "InscriptionInteractButton"
	interact_button.text = "İNCELE  •  E"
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
	if body.name != "Player":
		return
	player_nearby = true
	if is_instance_valid(interact_button):
		interact_button.visible = not bool(GameSession.story_flags.get(FLAG, false))


func _on_body_exited(body: Node3D) -> void:
	if body.name != "Player":
		return
	player_nearby = false
	if is_instance_valid(interact_button):
		interact_button.visible = false


func _interact() -> void:
	if not player_nearby or bool(GameSession.story_flags.get(FLAG, false)):
		return
	GameSession.set_story_flag(FLAG)
	if is_instance_valid(interact_button):
		interact_button.visible = false
	var world := get_parent()
	if world != null and world.has_node("CanvasLayer/Hint"):
		world.get_node("CanvasLayer/Hint").text = "Kadim Yazıt incelendi • Kül Geçidi'nin geçmişine dair bir iz buldun."
	if world != null and world.has_method("refresh_quest_objective"):
		world.refresh_quest_objective()
