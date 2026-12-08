extends Node

## The active battle party is always three unique heroes selected from the six-hero roster.
var selected_heroes: Array[String] = ["kael", "lyra", "soren"]

const HEROES := [
	{"id":"kael","name":"Kael Veyr","title":"Yeminli Muhafız","role":"Savunma","style":"Koruma, savunma ve karşı saldırı"},
	{"id":"lyra","name":"Lyra Venn","title":"Yıldız Arşivcisi","role":"Destek / Büyü","style":"İyileştirme, güçlendirme ve kaynak desteği"},
	{"id":"soren","name":"Soren Ashfall","title":"Alacakaranlık Gezgini","role":"Çevik Saldırı","style":"Hız, açık yakalama ve bozma"},
	{"id":"eira","name":"Eira Solenne","title":"Buz Kehanetçisi","role":"Kontrol","style":"Yavaşlatma ve düşman sırasını bozma"},
	{"id":"dain","name":"Dain Orvek","title":"Demir Vahşi","role":"Ağır Saldırı","style":"Sersemletme baskısı ve güçlü darbeler"},
	{"id":"nym","name":"Nym Aurel","title":"Peçe Bekçisi","role":"Taktik","style":"İşaretleme, yanıltma ve takım komboları"}
]

var unlocked_heroes: Array[String] = ["kael", "lyra", "soren"]
var story_flags: Dictionary = {}
# Campaign checkpoint data is persisted separately from combat progression.
var campaign_checkpoint: Dictionary = {"checkpoint_id":"","region_id":"","scene_path":"","world_position":[0.0,0.0,0.0],"quest_flags":{}}

func has_campaign_checkpoint() -> bool:
	var scene_path := String(campaign_checkpoint.get("scene_path", ""))
	return not String(campaign_checkpoint.get("checkpoint_id", "")).is_empty() and not scene_path.is_empty() and ResourceLoader.exists(scene_path)

func get_campaign_checkpoint() -> Dictionary:
	return campaign_checkpoint.duplicate(true)

func set_campaign_checkpoint(checkpoint_id: String, region_id: String, scene_path: String, world_position: Vector3, quest_flags: Dictionary = {}) -> bool:
	if checkpoint_id.strip_edges().is_empty() or region_id.strip_edges().is_empty():
		return false
	if not scene_path.begins_with("res://") or not ResourceLoader.exists(scene_path):
		return false
	campaign_checkpoint = {"checkpoint_id":checkpoint_id,"region_id":region_id,"scene_path":scene_path,"world_position":[world_position.x,world_position.y,world_position.z],"quest_flags":quest_flags.duplicate(true)}
	save_game()
	return true

func clear_campaign_checkpoint() -> void:
	campaign_checkpoint = {"checkpoint_id":"","region_id":"","scene_path":"","world_position":[0.0,0.0,0.0],"quest_flags":{}}
	save_game()

func continue_campaign() -> bool:
	if not has_campaign_checkpoint():
		return false
	return get_tree().change_scene_to_file(String(campaign_checkpoint["scene_path"])) == OK


func is_hero_unlocked(hero_id: String) -> bool:
	return _is_valid_hero(hero_id) and unlocked_heroes.has(hero_id)

func unlock_story_hero(hero_id: String) -> bool:
	if not _is_valid_hero(hero_id) or unlocked_heroes.has(hero_id) or hero_id == "dain":
		return false
	unlocked_heroes.append(hero_id)
	save_game()
	return true

func set_story_flag(flag_id: String, value: bool = true) -> void:
	if flag_id.strip_edges().is_empty():
		return
	story_flags[flag_id] = value
	save_game()

func recruit_dain() -> bool:
	if not bool(story_flags.get("dain_intro_complete", false)) or unlocked_heroes.has("dain"):
		return false
	if int(currencies.get("soluk_akce", 0)) < 8000:
		return false
	currencies["soluk_akce"] = int(currencies["soluk_akce"]) - 8000
	unlocked_heroes.append("dain")
	save_game()
	return true

func set_party(hero_ids: Array[String]) -> bool:
	if hero_ids.size() != 3:
		return false
	var unique_ids: Array[String] = []
	for hero_id in hero_ids:
		if not is_hero_unlocked(hero_id) or unique_ids.has(hero_id):
			return false
		unique_ids.append(hero_id)
	selected_heroes = unique_ids
	save_game()
	return true

## Start a fresh campaign only after the requested trio is fully validated.
## Invalid selections must never clear an existing checkpoint or story progress.
func start_new_campaign(hero_ids: Array[String]) -> bool:
	if hero_ids.size() != 3:
		return false
	var unique_ids: Array[String] = []
	for hero_id in hero_ids:
		if not is_hero_unlocked(hero_id) or unique_ids.has(hero_id):
			return false
		unique_ids.append(hero_id)
	selected_heroes = unique_ids
	story_flags.clear()
	campaign_checkpoint = {"checkpoint_id":"","region_id":"","scene_path":"","world_position":[0.0,0.0,0.0],"quest_flags":{}}
	save_game()
	return true

func _is_valid_hero(hero_id: String) -> bool:
	for hero in HEROES:
		if hero["id"] == hero_id:
			return true
	return false

# One shared level and one shared Skill Point pool apply to the full roster.
const MAX_HERO_LEVEL := 60
var shared_progress: Dictionary = {"level": 1, "xp": 0, "skill_points": 0}
var hero_progress: Dictionary = {}
var currencies: Dictionary = {"soluk_akce": 0, "yanki_kristali": 0, "kadim_muhur": 0}

func _ready() -> void:
	for hero in HEROES:
		hero_progress[String(hero["id"])] = {"level": 1, "xp": 0, "skill_points": 0}
	load_game()

func xp_required_for_next_level(level: int) -> int:
	return 100 + maxi(0, level - 1) * 35

func award_battle_rewards(xp_amount: int, ember_amount: int, shard_amount: int = 0) -> Dictionary:
	var old_level := int(shared_progress["level"])
	var result := {"xp_each": xp_amount, "embers": ember_amount, "dusk_shards": shard_amount, "level_ups": []}
	currencies["soluk_akce"] = int(currencies.get("soluk_akce", 0)) + ember_amount
	currencies["yanki_kristali"] = int(currencies.get("yanki_kristali", 0)) + shard_amount
	if old_level < MAX_HERO_LEVEL:
		shared_progress["xp"] = int(shared_progress["xp"]) + maxi(0, xp_amount)
		while int(shared_progress["level"]) < MAX_HERO_LEVEL and int(shared_progress["xp"]) >= xp_required_for_next_level(int(shared_progress["level"])):
			shared_progress["xp"] = int(shared_progress["xp"]) - xp_required_for_next_level(int(shared_progress["level"]))
			shared_progress["level"] = int(shared_progress["level"]) + 1
			var reached_level := int(shared_progress["level"])
			if reached_level % 2 == 0:
				shared_progress["skill_points"] = int(shared_progress["skill_points"]) + 1
			if reached_level % 10 == 0:
				result["level_ups"].append({"level": reached_level, "milestone": true})
			else:
				result["level_ups"].append({"level": reached_level, "milestone": false})
	for hero in HEROES:
		hero_progress[String(hero["id"])] = {"level": shared_progress["level"], "xp": shared_progress["xp"], "skill_points": shared_progress["skill_points"]}
	result["shared_level"] = int(shared_progress["level"])
	result["skill_points"] = int(shared_progress["skill_points"])
	save_game()
	return result

func get_hero_progress(hero_id: String) -> Dictionary:
	if not _is_valid_hero(hero_id):
		return {"level": int(shared_progress["level"]), "xp": int(shared_progress["xp"]), "skill_points": int(shared_progress["skill_points"])}
	return {"level": int(shared_progress["level"]), "xp": int(shared_progress["xp"]), "skill_points": int(shared_progress["skill_points"])}

# Skill trees are split into three distinct branches per hero.
const SKILL_TREES := {
	"kael": [
		{"id":"kael_guard_1","branch":"Muhafız","name":"Sarsılmaz Zırh","description":"Maksimum can +12.","cost":1,"requires":"","stat":"max_hp_bonus","value":12},
		{"id":"kael_guard_2","branch":"Muhafız","name":"Son Hat","description":"Maksimum can +18.","cost":1,"requires":"kael_guard_1","stat":"max_hp_bonus","value":18},
		{"id":"kael_oath_1","branch":"Yemin","name":"Keskin Yemin","description":"Temel saldırı +3.","cost":1,"requires":"","stat":"attack_bonus","value":3},
		{"id":"kael_oath_2","branch":"Yemin","name":"Karşı Darbe","description":"Temel saldırı +4.","cost":1,"requires":"kael_oath_1","stat":"attack_bonus","value":4},
		{"id":"kael_light_1","branch":"Işık","name":"Arındıran Işık","description":"İyileştirme gücü +6.","cost":1,"requires":"","stat":"healing_bonus","value":6},
		{"id":"kael_light_2","branch":"Işık","name":"Sığınak","description":"İyileştirme gücü +8.","cost":1,"requires":"kael_light_1","stat":"healing_bonus","value":8}
	],
	"lyra": [
		{"id":"lyra_star_1","branch":"Yıldız","name":"Parlak Akış","description":"İyileştirme gücü +8.","cost":1,"requires":"","stat":"healing_bonus","value":8},
		{"id":"lyra_star_2","branch":"Yıldız","name":"Kozmik Şifa","description":"İyileştirme gücü +12.","cost":1,"requires":"lyra_star_1","stat":"healing_bonus","value":12},
		{"id":"lyra_arcane_1","branch":"Arşiv","name":"Keskin Bilgi","description":"Temel saldırı +3.","cost":1,"requires":"","stat":"attack_bonus","value":3},
		{"id":"lyra_arcane_2","branch":"Arşiv","name":"Yıldız Mührü","description":"Temel saldırı +4.","cost":1,"requires":"lyra_arcane_1","stat":"attack_bonus","value":4},
		{"id":"lyra_guard_1","branch":"Koruma","name":"Sakin Zihin","description":"Maksimum can +10.","cost":1,"requires":"","stat":"max_hp_bonus","value":10},
		{"id":"lyra_guard_2","branch":"Koruma","name":"Işık Kalkanı","description":"Maksimum can +16.","cost":1,"requires":"lyra_guard_1","stat":"max_hp_bonus","value":16}
	],
	"soren": [
		{"id":"soren_edge_1","branch":"Keskinlik","name":"Hassas Darbe","description":"Temel saldırı +4.","cost":1,"requires":"","stat":"attack_bonus","value":4},
		{"id":"soren_edge_2","branch":"Keskinlik","name":"Açık Yarık","description":"Temel saldırı +5.","cost":1,"requires":"soren_edge_1","stat":"attack_bonus","value":5},
		{"id":"soren_wind_1","branch":"Rüzgâr","name":"Hafif Adım","description":"Maksimum can +10.","cost":1,"requires":"","stat":"max_hp_bonus","value":10},
		{"id":"soren_wind_2","branch":"Rüzgâr","name":"Fırtına Ritmi","description":"Temel saldırı +3.","cost":1,"requires":"soren_wind_1","stat":"attack_bonus","value":3},
		{"id":"soren_break_1","branch":"Bozma","name":"Denge Avcısı","description":"Denge hasarı +8%.","cost":1,"requires":"","stat":"break_bonus","value":8},
		{"id":"soren_break_2","branch":"Bozma","name":"Kırık Hat","description":"Denge hasarı +12%.","cost":1,"requires":"soren_break_1","stat":"break_bonus","value":12}
	],
	"eira": [
		{"id":"eira_frost_1","branch":"Kırağı","name":"Keskin Kırağı","description":"Temel saldırı +3.","cost":1,"requires":"","stat":"attack_bonus","value":3},
		{"id":"eira_frost_2","branch":"Kırağı","name":"Buz Kristali","description":"Temel saldırı +4.","cost":1,"requires":"eira_frost_1","stat":"attack_bonus","value":4},
		{"id":"eira_control_1","branch":"Kontrol","name":"Denge Mührü","description":"Denge hasarı +10%.","cost":1,"requires":"","stat":"break_bonus","value":10},
		{"id":"eira_control_2","branch":"Kontrol","name":"Sonsuz Kış","description":"Denge hasarı +15%.","cost":1,"requires":"eira_control_1","stat":"break_bonus","value":15},
		{"id":"eira_ward_1","branch":"Koruma","name":"Buz Zırhı","description":"Maksimum can +12.","cost":1,"requires":"","stat":"max_hp_bonus","value":12},
		{"id":"eira_ward_2","branch":"Koruma","name":"Donmuş Siper","description":"Maksimum can +18.","cost":1,"requires":"eira_ward_1","stat":"max_hp_bonus","value":18}
	],
	"dain": [
		{"id":"dain_forge_1","branch":"Demir","name":"Ağır Kol","description":"Temel saldırı +5.","cost":1,"requires":"","stat":"attack_bonus","value":5},
		{"id":"dain_forge_2","branch":"Demir","name":"Kırıcı Güç","description":"Temel saldırı +6.","cost":1,"requires":"dain_forge_1","stat":"attack_bonus","value":6},
		{"id":"dain_heart_1","branch":"Yürek","name":"Savaşçı Nefesi","description":"Maksimum can +14.","cost":1,"requires":"","stat":"max_hp_bonus","value":14},
		{"id":"dain_heart_2","branch":"Yürek","name":"Demir İrade","description":"Maksimum can +20.","cost":1,"requires":"dain_heart_1","stat":"max_hp_bonus","value":20},
		{"id":"dain_break_1","branch":"Sarsıntı","name":"Çatlatan Darbe","description":"Denge hasarı +8%.","cost":1,"requires":"","stat":"break_bonus","value":8},
		{"id":"dain_break_2","branch":"Sarsıntı","name":"Yıkım Çekici","description":"Denge hasarı +12%.","cost":1,"requires":"dain_break_1","stat":"break_bonus","value":12}
	],
	"nym": [
		{"id":"nym_veil_1","branch":"Peçe","name":"Gölge Kesiti","description":"Temel saldırı +3.","cost":1,"requires":"","stat":"attack_bonus","value":3},
		{"id":"nym_veil_2","branch":"Peçe","name":"Sessiz Sonuç","description":"Temel saldırı +4.","cost":1,"requires":"nym_veil_1","stat":"attack_bonus","value":4},
		{"id":"nym_tactic_1","branch":"Taktik","name":"Açık İşaret","description":"Denge hasarı +8%.","cost":1,"requires":"","stat":"break_bonus","value":8},
		{"id":"nym_tactic_2","branch":"Taktik","name":"Çözülme","description":"Denge hasarı +12%.","cost":1,"requires":"nym_tactic_1","stat":"break_bonus","value":12},
		{"id":"nym_survive_1","branch":"Hayatta Kalma","name":"Peçe Zırhı","description":"Maksimum can +10.","cost":1,"requires":"","stat":"max_hp_bonus","value":10},
		{"id":"nym_survive_2","branch":"Hayatta Kalma","name":"Son Gölge","description":"Maksimum can +16.","cost":1,"requires":"nym_survive_1","stat":"max_hp_bonus","value":16}
	]
}
var unlocked_skills: Dictionary = {}
const SAVE_PATH := "user://eternal_dusk_save.json"

func get_skill_tree(hero_id: String) -> Array:
	return (SKILL_TREES.get(hero_id, []) as Array).duplicate(true)

func unlock_skill(hero_id: String, skill_id: String) -> bool:
	if not SKILL_TREES.has(hero_id):
		return false
	if not unlocked_skills.has(hero_id):
		unlocked_skills[hero_id] = []
	var node: Dictionary = {}
	for candidate in SKILL_TREES[hero_id]:
		if candidate["id"] == skill_id:
			node = candidate
			break
	if node.is_empty() or unlocked_skills[hero_id].has(skill_id):
		return false
	var prerequisite := String(node["requires"])
	if not prerequisite.is_empty() and not unlocked_skills[hero_id].has(prerequisite):
		return false
	if int(shared_progress["skill_points"]) < int(node["cost"]):
		return false
	shared_progress["skill_points"] = int(shared_progress["skill_points"]) - int(node["cost"])
	for hero in HEROES:
		hero_progress[String(hero["id"])] = {"level": shared_progress["level"], "xp": shared_progress["xp"], "skill_points": shared_progress["skill_points"]}
	unlocked_skills[hero_id].append(skill_id)
	save_game()
	return true

func get_hero_bonuses(hero_id: String) -> Dictionary:
	var bonuses := {"attack_bonus": 0, "max_hp_bonus": 0, "healing_bonus": 0, "break_bonus": 0}
	for node in SKILL_TREES.get(hero_id, []):
		if unlocked_skills.get(hero_id, []).has(node["id"]):
			var stat := String(node["stat"])
			bonuses[stat] = int(bonuses.get(stat, 0)) + int(node["value"])
	return bonuses

func save_game() -> void:
	var data := {"selected_heroes": selected_heroes, "unlocked_heroes": unlocked_heroes, "story_flags": story_flags, "campaign_checkpoint": campaign_checkpoint, "shared_progress": shared_progress, "hero_progress": hero_progress, "currencies": currencies, "unlocked_skills": unlocked_skills, "inventory": inventory, "equipped_items": equipped_items, "equipment_ranks": equipment_ranks, "claimed_reward_sources": claimed_reward_sources}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_warning("Eternal Dusk save could not be written.")
		return
	file.store_string(JSON.stringify(data))
	file.close()

func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		push_warning("Eternal Dusk save could not be read.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		push_warning("Save file is invalid; starting with default progress.")
		return
	var data: Dictionary = parsed
	var saved_unlocked: Variant = data.get("unlocked_heroes", ["kael", "lyra", "soren"])
	if saved_unlocked is Array:
		for hero_id in saved_unlocked:
			var valid_id := String(hero_id)
			if _is_valid_hero(valid_id) and not unlocked_heroes.has(valid_id):
				unlocked_heroes.append(valid_id)
	for starter_id in ["kael", "lyra", "soren"]:
		if not unlocked_heroes.has(starter_id):
			unlocked_heroes.append(starter_id)
	var saved_flags: Variant = data.get("story_flags", {})
	if saved_flags is Dictionary:
		story_flags = saved_flags.duplicate(true)
	var saved_checkpoint: Variant = data.get("campaign_checkpoint", {})
	if saved_checkpoint is Dictionary:
		var saved_scene := String(saved_checkpoint.get("scene_path", ""))
		var saved_position: Variant = saved_checkpoint.get("world_position", [0.0, 0.0, 0.0])
		var saved_quests: Variant = saved_checkpoint.get("quest_flags", {})
		if saved_scene.begins_with("res://") and ResourceLoader.exists(saved_scene) and saved_position is Array and saved_position.size() == 3 and saved_quests is Dictionary:
			campaign_checkpoint = {"checkpoint_id":String(saved_checkpoint.get("checkpoint_id", "")),"region_id":String(saved_checkpoint.get("region_id", "")),"scene_path":saved_scene,"world_position":[float(saved_position[0]),float(saved_position[1]),float(saved_position[2])],"quest_flags":saved_quests.duplicate(true)}
			# Older saves may have checkpoint quest flags but no top-level story flags.
			# Keep explicit current story values (including false); only restore missing keys.
			for quest_flag in saved_quests:
				if not story_flags.has(quest_flag):
					story_flags[quest_flag] = saved_quests[quest_flag]
	var saved_party: Array = data.get("selected_heroes", [])
	if saved_party.size() == 3:
		var party_ids: Array[String] = []
		for hero_id in saved_party:
			party_ids.append(String(hero_id))
		if is_hero_unlocked(party_ids[0]) and is_hero_unlocked(party_ids[1]) and is_hero_unlocked(party_ids[2]) and party_ids[0] != party_ids[1] and party_ids[0] != party_ids[2] and party_ids[1] != party_ids[2]:
			selected_heroes = party_ids
	var saved_shared: Variant = data.get("shared_progress", {})
	if saved_shared is Dictionary and not saved_shared.is_empty():
		shared_progress = {"level": clampi(int(saved_shared.get("level", 1)), 1, MAX_HERO_LEVEL), "xp": maxi(0, int(saved_shared.get("xp", 0))), "skill_points": maxi(0, int(saved_shared.get("skill_points", 0)))}
	else:
		# Migrate older per-hero saves by taking the highest valid progression record.
		var saved_progress: Variant = data.get("hero_progress", {})
		if saved_progress is Dictionary:
			for hero_id in saved_progress:
				if _is_valid_hero(String(hero_id)) and saved_progress[hero_id] is Dictionary:
					var entry: Dictionary = saved_progress[hero_id]
					if int(entry.get("level", 1)) > int(shared_progress["level"]):
						shared_progress["level"] = clampi(int(entry.get("level", 1)), 1, MAX_HERO_LEVEL)
						shared_progress["xp"] = maxi(0, int(entry.get("xp", 0)))
						shared_progress["skill_points"] = maxi(0, int(entry.get("skill_points", 0)))
	for hero in HEROES:
		hero_progress[String(hero["id"])] = {"level": shared_progress["level"], "xp": shared_progress["xp"], "skill_points": shared_progress["skill_points"]}
	var saved_currencies: Variant = data.get("currencies", {})
	if saved_currencies is Dictionary:
		currencies["soluk_akce"] = maxi(0, int(saved_currencies.get("soluk_akce", saved_currencies.get("embers", 0))))
		currencies["yanki_kristali"] = maxi(0, int(saved_currencies.get("yanki_kristali", saved_currencies.get("dusk_shards", 0))))
		currencies["kadim_muhur"] = maxi(0, int(saved_currencies.get("kadim_muhur", 0)))
	var saved_skills: Variant = data.get("unlocked_skills", {})
	if saved_skills is Dictionary:
		for hero_id in saved_skills:
			if _is_valid_hero(String(hero_id)) and saved_skills[hero_id] is Array:
				var valid_ids: Array[String] = []
				for skill_id in saved_skills[hero_id]:
					for node in SKILL_TREES[String(hero_id)]:
						if node["id"] == skill_id and not valid_ids.has(String(skill_id)):
							valid_ids.append(String(skill_id))
				unlocked_skills[String(hero_id)] = valid_ids
	var saved_inventory: Variant = data.get("inventory", inventory)
	if saved_inventory is Array:
		var valid_inventory: Array[String] = []
		for item_id in saved_inventory:
			if EQUIPMENT.has(String(item_id)) and not valid_inventory.has(String(item_id)):
				valid_inventory.append(String(item_id))
		inventory = valid_inventory
	var saved_equipped: Variant = data.get("equipped_items", {})
	if saved_equipped is Dictionary:
		for hero_id in saved_equipped:
			if not _is_valid_hero(String(hero_id)) or not saved_equipped[hero_id] is Dictionary:
				continue
			var clean_slots := {"weapon":"","armor":"","accessory_1":"","accessory_2":""}
			for slot in clean_slots:
				var item_id := String(saved_equipped[hero_id].get(slot, ""))
				if item_id.is_empty() or not inventory.has(item_id) or not EQUIPMENT.has(item_id):
					continue
				var expected_type: String = "accessory" if String(slot).begins_with("accessory") else String(slot)
				if EQUIPMENT[item_id]["type"] == expected_type:
					clean_slots[slot] = item_id
			equipped_items[String(hero_id)] = clean_slots
	var saved_claims: Variant = data.get("claimed_reward_sources", [])
	if saved_claims is Array:
		for source_id in saved_claims:
			if (FIXED_BATTLE_LOOT.has(String(source_id)) or String(source_id).begins_with("battle:")) and not claimed_reward_sources.has(String(source_id)):
				claimed_reward_sources.append(String(source_id))
	var saved_ranks: Variant = data.get("equipment_ranks", {})
	if saved_ranks is Dictionary:
		for item_id in saved_ranks:
			if EQUIPMENT.has(String(item_id)) and inventory.has(String(item_id)):
				equipment_ranks[String(item_id)] = clampi(int(saved_ranks[item_id]), 0, 5)

const FIXED_BATTLE_LOOT := {
	"oath_eater_trial": {"items":["keen_ring"],"soluk_akce":0,"yanki_kristali":0}
}
var claimed_reward_sources: Array[String] = []

func claim_battle_completion_rewards(source_id: String, xp_amount: int, akce_amount: int, crystal_amount: int) -> Dictionary:
	var claim_id := "battle:" + source_id
	if source_id.strip_edges().is_empty() or claimed_reward_sources.has(claim_id):
		return {"xp_each":0,"embers":0,"dusk_shards":0,"level_ups":[],"shared_level":int(shared_progress["level"]),"skill_points":int(shared_progress["skill_points"])}
	# Record the claim before award_battle_rewards() saves. The reward and
	# its one-time claim marker are therefore persisted together in one save.
	claimed_reward_sources.append(claim_id)
	var rewards := award_battle_rewards(xp_amount, akce_amount, crystal_amount)
	return rewards

func claim_fixed_battle_loot(source_id: String) -> Dictionary:
	if not FIXED_BATTLE_LOOT.has(source_id) or claimed_reward_sources.has(source_id):
		return {"items":[],"soluk_akce":0,"yanki_kristali":0}
	var reward: Dictionary = FIXED_BATTLE_LOOT[source_id]
	var granted_items: Array[String] = []
	for item_id in reward["items"]:
		if EQUIPMENT.has(item_id) and not inventory.has(item_id):
			inventory.append(item_id)
			granted_items.append(item_id)
	currencies["soluk_akce"] = int(currencies.get("soluk_akce",0)) + int(reward["soluk_akce"])
	currencies["yanki_kristali"] = int(currencies.get("yanki_kristali",0)) + int(reward["yanki_kristali"])
	claimed_reward_sources.append(source_id)
	save_game()
	return {"items":granted_items,"soluk_akce":int(reward["soluk_akce"]),"yanki_kristali":int(reward["yanki_kristali"])}
# Equipment inventory prototype. Items are data-driven and never consumed when equipped.
const EQUIPMENT := {
	"kael_oathblade": {"name":"Yemin Kılıcı","type":"weapon","rarity":"common","heroes":["kael"],"attack":4,"defense":0,"cost":0,"material_cost":0},
	"lyra_archive_focus": {"name":"Arşiv Odağı","type":"weapon","rarity":"common","heroes":["lyra"],"attack":3,"defense":0,"cost":0,"material_cost":0},
	"soren_twin_blades": {"name":"Alacakaranlık İkizleri","type":"weapon","rarity":"common","heroes":["soren"],"attack":5,"defense":0,"cost":0,"material_cost":0},
	"eira_frost_lance": {"name":"Kırağı Mızrağı","type":"weapon","rarity":"common","heroes":["eira"],"attack":4,"defense":0,"cost":0,"material_cost":0},
	"dain_iron_maul": {"name":"Demir Ezici","type":"weapon","rarity":"common","heroes":["dain"],"attack":6,"defense":0,"cost":0,"material_cost":0},
	"nym_veil_blade": {"name":"Peçe Bıçağı","type":"weapon","rarity":"common","heroes":["nym"],"attack":4,"defense":0,"cost":0,"material_cost":0},
	"traveler_armor": {"name":"Gezgin Zırhı","type":"armor","rarity":"common","heroes":[],"attack":0,"defense":5,"cost":0,"material_cost":0},
	"oath_ring": {"name":"Yemin Yüzüğü","type":"accessory","rarity":"common","heroes":[],"attack":2,"defense":0,"cost":0,"material_cost":0},
	"ward_charm": {"name":"Siper Tılsımı","type":"accessory","rarity":"common","heroes":[],"attack":0,"defense":3,"cost":0,"material_cost":0},
	"keen_ring": {"name":"Keskinlik Yüzüğü","type":"accessory","rarity":"uncommon","heroes":[],"attack":4,"defense":0,"cost":650,"material_cost":0},
	"deep_guard": {"name":"Derin Muhafız","type":"accessory","rarity":"uncommon","heroes":[],"attack":0,"defense":6,"cost":700,"material_cost":0},
	"echo_pendant": {"name":"Yankı Kolyesi","type":"accessory","rarity":"rare","heroes":[],"attack":5,"defense":5,"cost":0,"material_cost":2}
}
var inventory: Array[String] = ["kael_oathblade","lyra_archive_focus","soren_twin_blades","eira_frost_lance","dain_iron_maul","nym_veil_blade","traveler_armor","oath_ring","ward_charm"]
var equipped_items: Dictionary = {}
var equipment_ranks: Dictionary = {}

func _ensure_equipment_slots(hero_id: String) -> void:
	if not equipped_items.has(hero_id):
		equipped_items[hero_id] = {"weapon":"","armor":"","accessory_1":"","accessory_2":""}

func get_equipment_catalog() -> Dictionary:
	return EQUIPMENT.duplicate(true)

func get_inventory() -> Array[String]:
	return inventory.duplicate()

func get_equipped_items(hero_id: String) -> Dictionary:
	_ensure_equipment_slots(hero_id)
	return (equipped_items[hero_id] as Dictionary).duplicate(true)

func equip_item(hero_id: String, item_id: String, slot: String) -> bool:
	if not _is_valid_hero(hero_id) or not EQUIPMENT.has(item_id) or not inventory.has(item_id):
		return false
	if not ["weapon","armor","accessory_1","accessory_2"].has(slot):
		return false
	var item: Dictionary = EQUIPMENT[item_id]
	var expected_type := "accessory" if slot.begins_with("accessory") else slot
	if String(item["type"]) != expected_type:
		return false
	var compatible: Array = item["heroes"]
	if not compatible.is_empty() and not compatible.has(hero_id):
		return false
	# An owned physical item can occupy only one slot across the entire roster.
	for owner_id in equipped_items:
		for existing_slot in equipped_items[owner_id]:
			if String(equipped_items[owner_id][existing_slot]) == item_id:
				equipped_items[owner_id][existing_slot] = ""
	_ensure_equipment_slots(hero_id)
	equipped_items[hero_id][slot] = item_id
	save_game()
	return true

func unequip_item(hero_id: String, slot: String) -> bool:
	if not _is_valid_hero(hero_id) or not ["weapon","armor","accessory_1","accessory_2"].has(slot):
		return false
	_ensure_equipment_slots(hero_id)
	equipped_items[hero_id][slot] = ""
	save_game()
	return true

func buy_equipment(item_id: String) -> bool:
	if not EQUIPMENT.has(item_id) or inventory.has(item_id):
		return false
	var item: Dictionary = EQUIPMENT[item_id]
	var price := int(item.get("cost", 0))
	var shards := int(item.get("material_cost", 0))
	if int(currencies.get("soluk_akce", 0)) < price or int(currencies.get("yanki_kristali", 0)) < shards:
		return false
	currencies["soluk_akce"] = int(currencies["soluk_akce"]) - price
	currencies["yanki_kristali"] = int(currencies["yanki_kristali"]) - shards
	inventory.append(item_id)
	save_game()
	return true

func upgrade_equipment(item_id: String) -> bool:
	if not inventory.has(item_id) or not EQUIPMENT.has(item_id):
		return false
	var rank := int(equipment_ranks.get(item_id, 0))
	if rank >= 5:
		return false
	var akce_cost := 250 + rank * 250
	var shard_cost := 0 if rank < 2 else 1
	if int(currencies.get("soluk_akce", 0)) < akce_cost or int(currencies.get("yanki_kristali", 0)) < shard_cost:
		return false
	currencies["soluk_akce"] = int(currencies["soluk_akce"]) - akce_cost
	currencies["yanki_kristali"] = int(currencies["yanki_kristali"]) - shard_cost
	equipment_ranks[item_id] = rank + 1
	save_game()
	return true

func get_equipment_stats(hero_id: String) -> Dictionary:
	var result := {"attack":0,"defense":0}
	var slots := get_equipped_items(hero_id)
	for item_id in slots.values():
		if String(item_id).is_empty() or not EQUIPMENT.has(item_id):
			continue
		var item: Dictionary = EQUIPMENT[item_id]
		var rank := int(equipment_ranks.get(item_id, 0))
		result["attack"] = int(result["attack"]) + int(item["attack"]) + rank * (1 if int(item["attack"]) > 0 else 0)
		result["defense"] = int(result["defense"]) + int(item["defense"]) + rank * (1 if int(item["defense"]) > 0 else 0)
	return result
