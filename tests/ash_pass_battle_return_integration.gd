extends SceneTree

const COMBAT_SCENE := preload("res://scenes/combat.tscn")
const SAVE_PATH := "user://eternal_dusk_save.json"
const TEST_TIMEOUT_SECONDS := 90.0

func _initialize() -> void:
	call_deferred("_run")

func _on_test_timeout() -> void:
	push_error("FAIL: Ash Pass battle return integration exceeded %.1f seconds." % TEST_TIMEOUT_SECONDS)
	quit(1)

func _run() -> void:
	print("[ASH PASS INTEGRATION] Stage 1/7: start watchdog and locate GameSession.")
	var watchdog := create_timer(TEST_TIMEOUT_SECONDS)
	watchdog.timeout.connect(_on_test_timeout)
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()
	var session := root.get_node_or_null("GameSession")
	assert(session != null, "GameSession autoload must be available.")

	print("[ASH PASS INTEGRATION] Stage 2/7: back up session state.")
	var original_flags: Dictionary = session.story_flags.duplicate(true)
	var original_claims: Array = session.claimed_reward_sources.duplicate()
	var original_currencies: Dictionary = session.currencies.duplicate(true)
	var original_progress: Dictionary = session.shared_progress.duplicate(true)
	var original_hero_progress: Dictionary = session.hero_progress.duplicate(true)

	session.story_flags["ash_pass_first_encounter_started"] = true
	session.story_flags.erase("ash_pass_first_encounter_complete")
	session.claimed_reward_sources.erase("battle:ash_pass_first_encounter")
	session.claimed_reward_sources.erase("oath_eater_trial")

	print("[ASH PASS INTEGRATION] Stage 3/7: instantiate the real combat scene.")
	var combat := COMBAT_SCENE.instantiate()
	root.add_child(combat)
	await process_frame
	print("[ASH PASS INTEGRATION] Stage 4/7: invoke the real victory completion handler.")
	combat._finish_battle(true)

	var passed := true
	if not bool(session.story_flags.get("ash_pass_first_encounter_complete", false)):
		push_error("Victory did not complete the Ash Pass encounter story flag.")
		passed = false
	if not session.claimed_reward_sources.has("battle:ash_pass_first_encounter"):
		push_error("Victory did not claim the Ash Pass battle reward.")
		passed = false
	if session.claimed_reward_sources.has("battle:oath_eater_trial"):
		push_error("Ash Pass victory consumed the canonical Oath-Eater battle reward.")
		passed = false
	if session.claimed_reward_sources.has("oath_eater_trial"):
		push_error("Ash Pass victory consumed canonical Oath-Eater fixed loot.")
		passed = false
	if combat.next_button.text != "KÜL GEÇİDİNE DÖN":
		push_error("Victory did not expose the return-to-Ash-Pass action.")
		passed = false

	print("[ASH PASS INTEGRATION] Stage 5/7: remove combat scene and restore session state.")
	combat.queue_free()
	await process_frame
	session.story_flags = original_flags
	session.claimed_reward_sources = original_claims
	session.currencies = original_currencies
	session.shared_progress = original_progress
	session.hero_progress = original_hero_progress

	print("[ASH PASS INTEGRATION] Stage 6/7: restore the original save file.")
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

	print("[ASH PASS INTEGRATION] Stage 7/7: report result.")
	if not passed:
		quit(1)
		return
	print("PASS: actual Ash Pass combat victory completes the quest, grants isolated rewards, and offers a return action.")
	quit(0)
