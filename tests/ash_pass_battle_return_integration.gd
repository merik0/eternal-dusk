extends Node

const COMBAT_SCENE := preload("res://scenes/combat.tscn")
const SAVE_PATH := "user://eternal_dusk_save.json"
const TEST_TIMEOUT_SECONDS := 30.0

var finished := false

func _ready() -> void:
	call_deferred("_run")

func _on_test_timeout() -> void:
	if finished:
		return
	push_error("FAIL: Ash Pass battle return integration exceeded %.1f seconds." % TEST_TIMEOUT_SECONDS)
	get_tree().quit(1)

func _run() -> void:
	print("[ASH PASS INTEGRATION] Stage 1/6: locate the real GameSession autoload.")
	var watchdog := get_tree().create_timer(TEST_TIMEOUT_SECONDS)
	watchdog.timeout.connect(_on_test_timeout)
	var session := get_node_or_null("/root/GameSession")
	if session == null:
		push_error("GameSession autoload is missing from the integration-test scene.")
		finished = true
		get_tree().quit(1)
		return

	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()
	print("[ASH PASS INTEGRATION] Stage 2/6: back up session and save state.")
	var original_flags: Dictionary = session.story_flags.duplicate(true)
	var original_claims: Array = session.claimed_reward_sources.duplicate()
	var original_currencies: Dictionary = session.currencies.duplicate(true)
	var original_progress: Dictionary = session.shared_progress.duplicate(true)
	var original_hero_progress: Dictionary = session.hero_progress.duplicate(true)

	session.story_flags["ash_pass_first_encounter_started"] = true
	session.story_flags.erase("ash_pass_first_encounter_complete")
	session.claimed_reward_sources.erase("battle:ash_pass_first_encounter")
	session.claimed_reward_sources.erase("oath_eater_trial")

	print("[ASH PASS INTEGRATION] Stage 3/6: instantiate the real combat scene.")
	var combat := COMBAT_SCENE.instantiate()
	get_tree().root.add_child(combat)
	await get_tree().process_frame
	var passed := true
	if not is_instance_valid(combat) or not combat.has_method("_finish_battle"):
		push_error("The real combat scene did not initialize its victory handler.")
		passed = false
	else:
		print("[ASH PASS INTEGRATION] Stage 4/6: invoke real victory handler.")
		combat._finish_battle(true)
		if not bool(session.story_flags.get("ash_pass_first_encounter_complete", false)):
			push_error("Victory did not complete the Ash Pass encounter story flag.")
			passed = false
		if not session.claimed_reward_sources.has("battle:ash_pass_first_encounter"):
			push_error("Victory did not claim the Ash Pass battle reward.")
			passed = false
		if session.claimed_reward_sources.has("battle:oath_eater_trial") or session.claimed_reward_sources.has("oath_eater_trial"):
			push_error("Ash Pass victory consumed a canonical Oath-Eater reward.")
			passed = false
		if combat.next_button.text != "KÜL GEÇİDİNE DÖN":
			push_error("Victory did not expose the return-to-Ash-Pass action.")
			passed = false

	print("[ASH PASS INTEGRATION] Stage 5/6: remove combat and restore session state.")
	if is_instance_valid(combat):
		combat.queue_free()
		await get_tree().process_frame
	session.story_flags = original_flags
	session.claimed_reward_sources = original_claims
	session.currencies = original_currencies
	session.shared_progress = original_progress
	session.hero_progress = original_hero_progress

	print("[ASH PASS INTEGRATION] Stage 6/6: restore save file and report.")
	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		if restore == null:
			push_error("Could not restore original save file.")
			passed = false
		else:
			restore.store_buffer(original_save)
			restore.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	finished = true
	if not passed:
		get_tree().quit(1)
		return
	print("PASS: real Ash Pass combat victory completes the quest, grants isolated rewards, and offers a return action.")
	get_tree().quit(0)
