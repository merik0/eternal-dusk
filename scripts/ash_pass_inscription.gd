extends Area3D

const FLAG := "ash_pass_ancient_inscription_found"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body.name != "Player" or GameSession.story_flags.get(FLAG, false):
		return
	GameSession.story_flags[FLAG] = true
	GameSession.save_game()
	var world := get_parent()
	if world != null and world.has_node("CanvasLayer/Hint"):
		world.get_node("CanvasLayer/Hint").text = "Kadim Yazıt keşfedildi • Kül Geçidi'nin geçmişine dair bir iz buldun."
	if world != null and world.has_method("refresh_quest_objective"):
		world.refresh_quest_objective()
