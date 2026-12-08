extends SceneTree

const SAVE_PATH := "user://eternal_dusk_save.json"
const TEST_TIMEOUT_SECONDS := 45.0

func _initialize() -> void:
	call_deferred("_run")

func _on_test_timeout() -> void:
	push_error("FAIL: Waystone Keeper quest progression test exceeded %.1f seconds." % TEST_TIMEOUT_SECONDS)
	quit(1)

func _run() -> void:
	print("[WAYSTONE TEST] Stage 1/8: starting test and watchdog.")
	var watchdog := create_timer(TEST_TIMEOUT_SECONDS)
	watchdog.timeout.connect(_on_test_timeout)

	# Use the project's actual autoload. WaystoneKeeper reads the global
	# GameSession singleton, so a separately-instantiated session would test
	# a different object and produce a false result.
	print("[WAYSTONE TEST] Stage 2/8: locating GameSession autoload.")
	var session := root.get_node_or_null("GameSession")
	assert(session != null, "The project GameSession autoload must be available.")

	# Keep this regression test isolated from a developer's existing save.
	print("[WAYSTONE TEST] Stage 3/8: backing up save data and story flags.")
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()
	var original_flags: Dictionary = session.story_flags.duplicate(true)
	session.story_flags = {}

	print("[WAYSTONE TEST] Stage 4/8: creating test world and Waystone Keeper.")
	var world := Node3D.new()
	var ui_layer := CanvasLayer.new()
	ui_layer.name = "CanvasLayer"
	world.add_child(ui_layer)
	root.add_child(world)

	var keeper_script := load("res://scripts/waystone_keeper.gd") as Script
	assert(keeper_script != null, "Waystone Keeper script must load successfully.")
	var keeper: Variant = Area3D.new()
	keeper.name = "WaystoneKeeper"
	keeper.set_script(keeper_script)
	world.add_child(keeper)
	print("[WAYSTONE TEST] Waiting for first process frame.")
	await process_frame
	assert(keeper.dialogue_panel != null, "Keeper must create its dialogue panel when the named world CanvasLayer exists.")
	assert(keeper.dialogue_label != null, "Keeper must create its dialogue label.")
	print("[WAYSTONE TEST] Stage 5/8: checking first interaction.")
	keeper.player_nearby = true
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_started", false)), "First Keeper interaction must start the inscription objective.")
	assert(not bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "The objective must not complete before the inscription is found.")
	assert(keeper.dialogue_label.text.contains("yazıtı bul"), "First dialogue must explain the inscription objective.")

	print("[WAYSTONE TEST] Stage 6/8: checking inscription turn-in.")
	keeper._close_dialogue()
	session.set_story_flag("ash_pass_ancient_inscription_found", true)
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "Returning after inspecting the inscription must complete the Keeper objective.")
	assert(keeper.dialogue_label.text.contains("Yazıtı buldun"), "Turn-in dialogue must acknowledge the found inscription.")

	print("[WAYSTONE TEST] Stage 7/8: checking completed interaction.")
	keeper._close_dialogue()
	keeper._interact()
	assert(bool(session.story_flags.get("ash_pass_waystone_task_complete", false)), "Repeated Keeper interaction must preserve completed objective.")
	assert(keeper.dialogue_label.text.contains("dikkatli ol"), "Completed objective must show the post-turn-in dialogue.")

	print("[WAYSTONE TEST] Stage 8/8: restoring world and original save data.")
	world.queue_free()
	await process_frame
	session.story_flags = original_flags

	# Restore the exact save bytes because set_story_flag() persists each step.
	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore != null, "Could not restore original save file.")
		restore.store_buffer(original_save)
		restore.close()
	else:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))

	print("PASS: Waystone Keeper quest progresses using the real GameSession autoload; existing save data is preserved.")
	quit(0)
