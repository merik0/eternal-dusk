extends Area3D

const QUEST_COMPLETE := "ash_pass_waystone_task_complete"
const ENCOUNTER_STARTED := "ash_pass_first_encounter_started"
const ENCOUNTER_COMPLETE := "ash_pass_first_encounter_complete"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body.name != "Player":
		return
	if bool(GameSession.story_flags.get(ENCOUNTER_COMPLETE, false)) or bool(GameSession.story_flags.get(ENCOUNTER_STARTED, false)):
		return
	if not bool(GameSession.story_flags.get(QUEST_COMPLETE, false)):
		var hint: Label = get_parent().get_node_or_null("CanvasLayer/Hint")
		if hint != null:
			hint.text = "Yol kapalı. Önce Yol Bekçisi'nin görevini tamamla."
		return
	GameSession.set_story_flag(ENCOUNTER_STARTED)
	get_tree().change_scene_to_file("res://scenes/combat.tscn")
