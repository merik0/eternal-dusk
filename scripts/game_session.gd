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

func set_party(hero_ids: Array[String]) -> bool:
	if hero_ids.size() != 3:
		return false
	var unique_ids: Array[String] = []
	for hero_id in hero_ids:
		if not _is_valid_hero(hero_id) or unique_ids.has(hero_id):
			return false
		unique_ids.append(hero_id)
	selected_heroes = unique_ids
	return true

func _is_valid_hero(hero_id: String) -> bool:
	for hero in HEROES:
		if hero["id"] == hero_id:
			return true
	return false

# Shared progression data: each recruited hero keeps their own level and skill points.
const MAX_HERO_LEVEL := 50
var hero_progress: Dictionary = {}
var currencies: Dictionary = {"embers": 0, "dusk_shards": 0}

func _ready() -> void:
	for hero in HEROES:
		var hero_id := String(hero["id"])
		hero_progress[hero_id] = {"level": 1, "xp": 0, "skill_points": 0}

func xp_required_for_next_level(level: int) -> int:
	return 100 + maxi(0, level - 1) * 35

func award_battle_rewards(xp_amount: int, ember_amount: int, shard_amount: int = 0) -> Dictionary:
	var result := {"xp_each": xp_amount, "embers": ember_amount, "dusk_shards": shard_amount, "level_ups": []}
	currencies["embers"] = int(currencies.get("embers", 0)) + ember_amount
	currencies["dusk_shards"] = int(currencies.get("dusk_shards", 0)) + shard_amount
	for hero_id in selected_heroes:
		if not hero_progress.has(hero_id):
			hero_progress[hero_id] = {"level": 1, "xp": 0, "skill_points": 0}
		var progress: Dictionary = hero_progress[hero_id]
		if int(progress["level"]) >= MAX_HERO_LEVEL:
			continue
		progress["xp"] = int(progress["xp"]) + xp_amount
		var gained_levels := 0
		while int(progress["level"]) < MAX_HERO_LEVEL and int(progress["xp"]) >= xp_required_for_next_level(int(progress["level"])):
			progress["xp"] = int(progress["xp"]) - xp_required_for_next_level(int(progress["level"]))
			progress["level"] = int(progress["level"]) + 1
			progress["skill_points"] = int(progress["skill_points"]) + 1
			gained_levels += 1
		if gained_levels > 0:
			result["level_ups"].append({"hero_id": hero_id, "level": int(progress["level"]), "gained": gained_levels})
		hero_progress[hero_id] = progress
	return result

func get_hero_progress(hero_id: String) -> Dictionary:
	return (hero_progress.get(hero_id, {"level": 1, "xp": 0, "skill_points": 0}) as Dictionary).duplicate(true)
