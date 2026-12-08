extends SceneTree

const KEEPER_SCRIPT = preload("res://scripts/waystone_keeper.gd")
const SESSION_SCRIPT = preload("res://scripts/game_session.gd")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var session = SESSION_SCRIPT.new()
	session.name = "GameSession"
	root.add_child(session)
	var original_flags: Dictionary = session.story_flags.duplicate(true)
	var world := Node3D.new()
	var ui_layer := CanvasLayer.new()
	world.add_child(ui_layer)
	root.add_child(world)

	var keeper := Area3D.new()
	keeper.name = "WaystoneKeeper"
	keeper.set_script(KEEPER_SCRIPT)
	world.add_child(keeper)
	await process_frame

	keeper.player_nearby = true
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_started", false)), "First Keeper interaction must start the inscription objective.")
	assert(not bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "The objective must not complete before the inscription is found.")
	assert(keeper.dialogue_label.text.contains("yazıtı bul"), "First dialogue must explain the inscription objective.")

	keeper._close_dialogue()
	session.set_story_flag("ash_pass_ancient_inscription_found", true)
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "Returning after inspecting the inscription must complete the Keeper objective.")
	assert(keeper.dialogue_label.text.contains("Yazıtı buldun"), "Turn-in dialogue must acknowledge the found inscription.")

	keeper._close_dialogue()
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "Repeated Keeper interaction must preserve completed objective.")
	assert(keeper.dialogue_label.text.contains("dikkatli ol"), "Completed objective must show the post-turn-in dialogue.")

	world.queue_free()
	session.story_flags = original_flags
	session.save_game()
	print("PASS: Waystone Keeper quest progresses from first talk to inscription turn-in and post-completion dialogue.")
	quit(0)
