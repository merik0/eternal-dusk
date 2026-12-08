extends SceneTree

const SESSION_SCRIPT = preload("res://scripts/game_session.gd")
const SAVE_PATH := "user://eternal_dusk_save.json"
const TEST_SOURCE := "automated_reward_idempotency_test"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()

	var first_session := SESSION_SCRIPT.new()
	root.add_child(first_session)

	var first := first_session.claim_battle_completion_rewards(TEST_SOURCE, 17, 23, 2)
	assert(int(first.get("xp_each", 0)) == 17, "First claim must award XP.")
	assert(int(first.get("embers", 0)) == 23, "First claim must award Soluk Akçe.")
	assert(int(first.get("dusk_shards", 0)) == 2, "First claim must award Yankı Kristali.")

	var duplicate := first_session.claim_battle_completion_rewards(TEST_SOURCE, 17, 23, 2)
	assert(int(duplicate.get("xp_each", -1)) == 0, "Duplicate claim must not award XP.")
	assert(int(duplicate.get("embers", -1)) == 0, "Duplicate claim must not award Soluk Akçe.")
	assert(int(duplicate.get("dusk_shards", -1)) == 0, "Duplicate claim must not award Yankı Kristali.")

	var reloaded_session := SESSION_SCRIPT.new()
	root.add_child(reloaded_session)
	var after_reload := reloaded_session.claim_battle_completion_rewards(TEST_SOURCE, 17, 23, 2)
	assert(int(after_reload.get("xp_each", -1)) == 0, "Claim marker must persist after save reload.")
	assert(int(after_reload.get("embers", -1)) == 0, "Currency must not be awarded again after reload.")
	assert(int(after_reload.get("dusk_shards", -1)) == 0, "Crystals must not be awarded again after reload.")

	first_session.queue_free()
	reloaded_session.queue_free()

	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore != null, "Could not restore original save file.")
		restore.store_buffer(original_save)
		restore.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: battle reward claims are one-time and remain claimed after reload.")
	quit(0)
