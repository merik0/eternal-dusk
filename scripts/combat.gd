extends Control

## First playable turn-based combat slice. Intentionally uses placeholder UI and
## values so the combat loop can be tested before final art and animation exist.

const HERO_MAX_HP := 100
const ENEMY_MAX_HP := 72
const ENEMY_DAMAGE := 9
const SKILL_COST := 1

var heroes: Array[Dictionary] = []
var enemies: Array[Dictionary] = []
var active_hero_index := 0
var round_number := 1
var team_guard := false
var battle_finished := false
var selected_enemy_index := 0
var next_attack_bonus := 0
var using_ultimate := false
var boss_spawned := false
var battle_rewards_granted := false
var target_buttons: Array[Button] = []
var target_row: HBoxContainer

var title_label: Label
var round_label: Label
var party_label: Label
var enemy_label: Label
var intent_label: Label
var turn_label: Label
var result_summary_label: Label
var log_label: RichTextLabel
var basic_button: Button
var skill_button: Button
var defend_button: Button
var ultimate_button: Button
var next_button: Button

func _ready() -> void:
	_setup_battle_data()
	_build_ui()
	_refresh_ui()
	_log("Savaş başladı. Düşman niyeti açıkça gösterilir; sıranı planla.")

func _setup_battle_data() -> void:
	heroes.clear()
	for hero_id in GameSession.selected_heroes:
		var hero := _hero_data(hero_id)
		var bonuses: Dictionary = GameSession.get_hero_bonuses(hero_id)
		var gear: Dictionary = GameSession.get_equipment_stats(hero_id)
		hero["skill_bonuses"] = bonuses
		hero["gear_defense"] = int(gear["defense"])
		hero["basic"] = int(hero["basic"]) + int(bonuses["attack_bonus"]) + int(gear["attack"])
		hero["max_hp"] = HERO_MAX_HP + int(bonuses["max_hp_bonus"])
		hero["hp"] = hero["max_hp"]
		hero["energy"] = 2
		hero["ultimate"] = 0
		hero["level"] = int(GameSession.get_hero_progress(hero_id)["level"])
		heroes.append(hero)

	enemies = [
		{"name":"Oathless Sentry","role":"hunter","hp":ENEMY_MAX_HP,"max_hp":ENEMY_MAX_HP,"alive":true,"element":"Gölge","weakness":"Işık","break":0,"break_max":45,"broken":false,"intent":"Hızlı Saldırı","damage":9,"shield":0},
		{"name":"Oathless Channeler","role":"channeler","hp":ENEMY_MAX_HP,"max_hp":ENEMY_MAX_HP,"alive":true,"element":"Taş","weakness":"Buz","break":0,"break_max":45,"broken":false,"intent":"Mühürlü Işın","damage":9,"shield":0},
		{"name":"Oathless Warden","role":"warden","hp":82,"max_hp":82,"alive":true,"element":"Taş","weakness":"Ateş","break":0,"break_max":55,"broken":false,"intent":"Koruyucu Mühür","damage":7,"shield":0}
	]

func _hero_data(hero_id: String) -> Dictionary:
	var data := {
		"kael":{"name":"Kael","role":"Koruyucu","element":"Işık","basic":13,"skill":"Muhafız Duruşu","skill_desc":"Takımı bir sonraki düşman saldırısından korur."},
		"lyra":{"name":"Lyra","role":"Destek","element":"Yıldız","basic":9,"skill":"Yıldız Onarımı","skill_desc":"Tüm ekibi 24 can iyileştirir."},
		"soren":{"name":"Soren","role":"Çevik saldırı","element":"Rüzgâr","basic":15,"skill":"Açık Yakalama","skill_desc":"Bir düşmana 27 hasar verir."},
		"eira":{"name":"Eira","role":"Kontrol","element":"Buz","basic":11,"skill":"Kırağı Mührü","skill_desc":"Bir düşmana 20 hasar verir; sonraki saldırısını zayıflatır."},
		"dain":{"name":"Dain","role":"Ağır saldırı","element":"Ateş","basic":16,"skill":"Demir Darbe","skill_desc":"Bir düşmana 29 hasar verir."},
		"nym":{"name":"Nym","role":"Taktik","element":"Gölge","basic":10,"skill":"Peçe İşareti","skill_desc":"Bir düşmana 23 hasar verir; sonraki müttefik saldırısını güçlendirir."}
	}
	return (data.get(hero_id, data["kael"]) as Dictionary).duplicate(true)

func _build_ui() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.018, 0.025, 0.041, 1.0)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 24)
	margin.add_theme_constant_override("margin_right", 24)
	margin.add_theme_constant_override("margin_top", 18)
	margin.add_theme_constant_override("margin_bottom", 18)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 10)
	margin.add_child(layout)

	title_label = _label("ETERNAL DUSK  •  İLK SAVAŞ", 25, Color(0.88, 0.83, 0.70))
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layout.add_child(title_label)

	round_label = _label("", 17, Color(0.53, 0.72, 0.72))
	round_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layout.add_child(round_label)

	var enemy_title := _label("DÜŞMANLAR", 17, Color(0.82, 0.72, 0.61))
	layout.add_child(enemy_title)
	enemy_label = _label("", 18, Color(0.91, 0.89, 0.83))
	enemy_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(enemy_label)
	intent_label = _label("", 16, Color(0.88, 0.65, 0.48))
	intent_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(intent_label)

	var target_title := _label("HEDEF SEÇ", 15, Color(0.53, 0.72, 0.72))
	layout.add_child(target_title)
	target_row = HBoxContainer.new()
	target_row.add_theme_constant_override("separation", 8)
	layout.add_child(target_row)
	for i in range(enemies.size()):
		var target_button := _make_button("DÜŞMAN %d" % (i + 1))
		target_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		target_button.pressed.connect(_on_target_selected.bind(i))
		target_row.add_child(target_button)
		target_buttons.append(target_button)

	var separator := HSeparator.new()
	layout.add_child(separator)

	party_label = _label("", 17, Color(0.82, 0.86, 0.84))
	party_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(party_label)
	turn_label = _label("", 19, Color(0.88, 0.83, 0.70))
	layout.add_child(turn_label)
	result_summary_label = _label("", 17, Color(0.84, 0.82, 0.72))
	result_summary_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	result_summary_label.custom_minimum_size = Vector2(0, 54)
	result_summary_label.visible = false
	layout.add_child(result_summary_label)

	var actions_title := _label("AKSİYON", 16, Color(0.53, 0.72, 0.72))
	layout.add_child(actions_title)
	basic_button = _make_button("TEMEL SALDIRI")
	skill_button = _make_button("YETENEK")
	defend_button = _make_button("SAVUN")
	ultimate_button = _make_button("NİHAİ YETENEK")
	next_button = _make_button("YENİDEN DENE")
	layout.add_child(basic_button)
	layout.add_child(skill_button)
	layout.add_child(defend_button)
	layout.add_child(ultimate_button)
	layout.add_child(next_button)
	basic_button.pressed.connect(_on_basic_pressed)
	skill_button.pressed.connect(_on_skill_pressed)
	defend_button.pressed.connect(_on_defend_pressed)
	ultimate_button.pressed.connect(_on_ultimate_pressed)
	next_button.pressed.connect(_on_retry_pressed)

	var log_title := _label("SAVAŞ GÜNLÜĞÜ", 15, Color(0.53, 0.72, 0.72))
	layout.add_child(log_title)
	log_label = RichTextLabel.new()
	log_label.bbcode_enabled = false
	log_label.fit_content = true
	log_label.scroll_following = true
	log_label.custom_minimum_size = Vector2(0, 100)
	log_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	log_label.add_theme_color_override("default_color", Color(0.74, 0.78, 0.78))
	layout.add_child(log_label)

func _label(value: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label

func _make_button(value: String) -> Button:
	var button := Button.new()
	button.text = value
	button.custom_minimum_size = Vector2(0, 48)
	button.add_theme_font_size_override("font_size", 17)
	return button

func _refresh_ui() -> void:
	round_label.text = "TUR %d" % round_number
	var enemy_lines: Array[String] = []
	var alive_count := 0
	for enemy in enemies:
		if enemy["alive"]:
			alive_count += 1
			enemy_lines.append("%s  •  %d/%d CAN  •  Kalkan %d  •  %s  •  Denge %d/%d%s" % [enemy["name"], enemy["hp"], enemy["max_hp"], int(enemy.get("shield", 0)), enemy["element"], enemy["break"], enemy["break_max"], "  •  SERSEM" if enemy["broken"] else ""])
		else:
			enemy_lines.append("%s  •  Etkisiz" % enemy["name"])
	enemy_label.text = "\n".join(enemy_lines)
	var intent_target := _first_living_hero()
	var intent_name: String = String(heroes[intent_target]["name"]) if intent_target >= 0 else "—"
	var intents: Array[String] = []
	for enemy in enemies:
		if enemy["alive"]:
			intents.append("%s: %s" % [enemy["name"], enemy.get("intent", "Saldırı")])
	intent_label.text = "DÜŞMAN NİYETİ: " + (" | ".join(intents) if not intents.is_empty() else "Tehdit yok.")
	_refresh_target_buttons()
	var party_lines: Array[String] = []
	for i in range(heroes.size()):
		var hero: Dictionary = heroes[i]
		var marker := "▶ " if i == active_hero_index and not battle_finished else "  "
		party_lines.append("%s%s  SV.%d (%s / %s)  %d/%d CAN  •  Enerji %d  •  Özel %%%d" % [marker, hero["name"], hero["level"], hero["role"], hero["element"], hero["hp"], hero["max_hp"], hero["energy"], hero["ultimate"]])
	party_label.text = "\n".join(party_lines)

	if not battle_finished and heroes.size() > 0:
		var active: Dictionary = heroes[active_hero_index]
		turn_label.text = "SIRA: %s  |  %s\n%s" % [active["name"], active["skill"], active["skill_desc"]]
	else:
		turn_label.text = "SAVAŞ TAMAMLANDI" if battle_finished else ""

	var can_act: bool = not battle_finished and heroes.size() > 0 and int(heroes[active_hero_index]["hp"]) > 0
	basic_button.disabled = not can_act or alive_count == 0
	skill_button.disabled = not can_act or alive_count == 0 or heroes[active_hero_index]["energy"] < SKILL_COST
	defend_button.disabled = not can_act
	ultimate_button.disabled = not can_act or int(heroes[active_hero_index]["ultimate"]) < 100
	ultimate_button.visible = not battle_finished
	ultimate_button.text = "NİHAİ YETENEK (%d%%)" % int(heroes[active_hero_index]["ultimate"]) if heroes.size() > 0 else "NİHAİ YETENEK"
	basic_button.visible = not battle_finished
	skill_button.visible = not battle_finished
	defend_button.visible = not battle_finished
	next_button.visible = battle_finished

func _on_basic_pressed() -> void:
	if not _can_player_act():
		return
	var target := _valid_selected_enemy()
	if target == -1:
		return
	var hero: Dictionary = heroes[active_hero_index]
	var damage: int = int(hero["basic"]) + maxi(0, int(hero["level"]) - 1) + next_attack_bonus
	next_attack_bonus = 0
	_damage_enemy(target, damage)
	_log("%s temel saldırı yaptı: %d hasar." % [hero["name"], damage])
	_advance_hero()

func _on_skill_pressed() -> void:
	if not _can_player_act():
		return
	var hero: Dictionary = heroes[active_hero_index]
	if hero["energy"] < SKILL_COST:
		return
	hero["energy"] -= SKILL_COST
	var hero_id := String(GameSession.selected_heroes[active_hero_index])
	match hero_id:
		"kael":
			team_guard = true
			_log("Kael Muhafız Duruşu kullandı. Takım bu tur daha az hasar alacak.")
		"lyra":
			var heal_amount := 24 + int(hero["skill_bonuses"]["healing_bonus"])
			for ally in heroes:
				ally["hp"] = mini(int(ally["max_hp"]), int(ally["hp"]) + heal_amount)
			_log("Lyra Yıldız Onarımı kullandı. Ekip %d can iyileştirildi." % heal_amount)
		"eira":
			var target := _valid_selected_enemy()
			if target >= 0:
				var damage := 20 + int(hero["skill_bonuses"]["attack_bonus"])
				_damage_enemy(target, damage)
				if enemies[target]["alive"]:
					enemies[target]["weakened"] = true
				_log("Eira Kırağı Mührü kullandı. Seçilen düşman zayıflatıldı.")
		"nym":
			var target := _valid_selected_enemy()
			if target >= 0:
				var damage := 23 + int(hero["skill_bonuses"]["attack_bonus"])
				_damage_enemy(target, damage)
				next_attack_bonus = 8
				_log("Nym Peçe İşareti koydu. Sonraki saldırı 8 ek hasar verecek.")
		"dain":
			var target := _valid_selected_enemy()
			if target >= 0:
				var damage := 29 + int(hero["skill_bonuses"]["attack_bonus"])
				_damage_enemy(target, damage)
				_log("Dain Demir Darbe kullandı: %d hasar." % damage)
		_:
			var target := _valid_selected_enemy()
			if target >= 0:
				var damage := 27 + int(hero["skill_bonuses"]["attack_bonus"])
				_damage_enemy(target, damage)
				_log("Soren Açık Yakalama kullandı: %d hasar." % damage)
	_advance_hero()

func _on_ultimate_pressed() -> void:
	if not _can_player_act():
		return
	var hero: Dictionary = heroes[active_hero_index]
	if int(hero["ultimate"]) < 100:
		return
	hero["ultimate"] = 0
	using_ultimate = true
	var hero_id := String(GameSession.selected_heroes[active_hero_index])
	match hero_id:
		"kael":
			team_guard = true
			for ally in heroes:
				ally["hp"] = mini(int(ally["max_hp"]), int(ally["hp"]) + 18)
			_log("Kael — SON KALE: Takım iyileşti ve bu tur güçlü koruma kazandı.")
		"lyra":
			for ally in heroes:
				ally["hp"] = mini(int(ally["max_hp"]), int(ally["hp"]) + 42)
			_log("Lyra — YILDIZ YAĞMURU: Tüm ekip büyük ölçüde iyileşti.")
		"soren":
			var target := _valid_selected_enemy()
			if target >= 0:
				_damage_enemy(target, 48)
			_log("Soren — SONSUZ HAMLE: Hedefe ağır hasar verildi.")
		"eira":
			var target := _valid_selected_enemy()
			if target >= 0:
				_damage_enemy(target, 34)
				if enemies[target]["alive"]:
					enemies[target]["weakened"] = true
					enemies[target]["break"] = mini(int(enemies[target]["break_max"]), int(enemies[target]["break"]) + 30)
			_log("Eira — KIŞIN HÜKMÜ: Hedef hasar aldı ve dengesi sarsıldı.")
		"dain":
			var target := _valid_selected_enemy()
			if target >= 0:
				_damage_enemy(target, 55)
			_log("Dain — KIRILMA NOKTASI: Çok yüksek tek hedef hasarı.")
		_:
			var target := _valid_selected_enemy()
			if target >= 0:
				_damage_enemy(target, 36)
			next_attack_bonus = 18
			_log("Nym — PEÇENİN ÇÖZÜLÜŞÜ: Hedef vuruldu; sonraki saldırı güçlendi.")
	_advance_hero()
func _on_target_selected(index: int) -> void:
	if index >= 0 and index < enemies.size() and enemies[index]["alive"] and not battle_finished:
		selected_enemy_index = index
		_refresh_ui()

func _valid_selected_enemy() -> int:
	if selected_enemy_index >= 0 and selected_enemy_index < enemies.size() and enemies[selected_enemy_index]["alive"]:
		return selected_enemy_index
	selected_enemy_index = _first_living_enemy()
	return selected_enemy_index

func _refresh_target_buttons() -> void:
	while target_buttons.size() < enemies.size():
		var i := target_buttons.size()
		var button := _make_button(String(enemies[i]["name"]))
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(_on_target_selected.bind(i))
		target_row.add_child(button)
		target_buttons.append(button)
	for i in range(target_buttons.size()):
		var button := target_buttons[i]
		button.disabled = battle_finished or not enemies[i]["alive"]
		button.text = ("▶ " if i == selected_enemy_index else "") + String(enemies[i]["name"])

func _on_defend_pressed() -> void:
	if not _can_player_act():
		return
	var hero: Dictionary = heroes[active_hero_index]
	hero["guarding"] = true
	hero["energy"] = mini(2, int(hero["energy"]) + 1)
	_log("%s savunmaya geçti ve 1 enerji kazandı." % hero["name"])
	_advance_hero()

func _advance_hero() -> void:
	if _check_battle_end():
		return
	var next_index := active_hero_index + 1
	while next_index < heroes.size() and heroes[next_index]["hp"] <= 0:
		next_index += 1
	if next_index < heroes.size():
		active_hero_index = next_index
	else:
		_enemy_phase()
		if not _check_battle_end():
			round_number += 1
			active_hero_index = _first_living_hero()
			if active_hero_index == -1:
				_finish_battle(false)
				return
			for hero in heroes:
				hero["energy"] = mini(2, int(hero["energy"]) + 1)
	_refresh_ui()

func _enemy_phase() -> void:
	_log("Düşman turu başladı.")
	for i in range(enemies.size()):
		var enemy: Dictionary = enemies[i]
		if not enemy["alive"]:
			continue
		if enemy.get("broken", false):
			enemy["broken"] = false
			if enemy.get("role", "") == "channeler":
				enemy["charging"] = false
			enemy["intent"] = "Sarsıntıdan toparlanıyor"
			_log("%s DENGE KIRILMASI nedeniyle bu tur saldırmadı." % enemy["name"])
			continue
		if enemy.get("role", "") == "warden":
			for ally in enemies:
				if ally["alive"] and ally != enemy:
					ally["shield"] = int(ally.get("shield", 0)) + 12
			_log("%s hayatta kalan düşmanlara 12 kalkan verdi." % enemy["name"])
			enemy["intent"] = "Koruyucu Mühür"
			continue
		if enemy.get("role", "") == "channeler" and enemy.get("charging", false):
			for ally_index in range(heroes.size()):
				if heroes[ally_index]["hp"] > 0:
					heroes[ally_index]["hp"] = maxi(0, int(heroes[ally_index]["hp"]) - 16)
					_log("%s büyüsünü serbest bıraktı: tüm ekibe 16 hasar." % enemy["name"])
			enemy["charging"] = false
			enemy["intent"] = "Mühürlü Işın"
			continue
		if enemy.get("role", "") == "channeler":
			enemy["charging"] = true
			enemy["intent"] = "GÜÇ TOPLUYOR — sıradaki tur takım saldırısı"
			_log("%s güçlü bir büyü hazırlıyor! Denge kırılmasıyla durdurulabilir." % enemy["name"])
			continue
		var target := _first_living_hero()
		if enemy.get("role", "") == "hunter":
			target = _lowest_hp_hero()
		elif enemy.get("role", "") == "boss":
			var marked_target := int(enemy.get("mark_target", -1))
			target = marked_target if marked_target >= 0 and marked_target < heroes.size() and heroes[marked_target]["hp"] > 0 else _first_living_hero()
		if target == -1:
			break
		var damage := int(enemy.get("damage", ENEMY_DAMAGE))
		if enemy.get("role", "") == "boss":
			damage = 17 if int(enemy.get("phase", 1)) == 1 else 22
		if enemy.get("weakened", false):
			damage = int(damage * 0.6)
			enemy["weakened"] = false
		damage = maxi(1, damage - int(heroes[target].get("gear_defense", 0)))
		if team_guard:
			damage = int(ceil(float(damage) * 0.5))
		if heroes[target].get("guarding", false):
			damage = int(ceil(float(damage) * 0.5))
			heroes[target]["guarding"] = false
		heroes[target]["hp"] = maxi(0, int(heroes[target]["hp"]) - damage)
		heroes[target]["ultimate"] = mini(100, int(heroes[target]["ultimate"]) + 12)
		_log("%s, %s kahramanına %d hasar verdi." % [enemy["name"], heroes[target]["name"], damage])
		if enemy.get("role", "") == "boss" and int(enemy.get("phase", 1)) == 1:
			enemy["mark_target"] = (target + 1) % heroes.size()
			while heroes[int(enemy["mark_target"])]["hp"] <= 0:
				enemy["mark_target"] = (int(enemy["mark_target"]) + 1) % heroes.size()
			enemy["intent"] = "Yemin Damgası → %s" % heroes[int(enemy["mark_target"])]["name"]
		if enemy.get("role", "") == "boss" and int(enemy.get("phase", 1)) == 2:
			for ally in heroes:
				if ally["hp"] > 0:
					ally["hp"] = maxi(0, int(ally["hp"]) - 5)
			_log("Oath-Eater'ın ikinci fazı alana yankı hasarı yayıyor.")
		if enemy.get("role", "") == "hunter":
			enemy["intent"] = "En zayıf kahramanı avlıyor"
	team_guard = false
	for hero in heroes:
		hero["guarding"] = false

func _lowest_hp_hero() -> int:
	var chosen := -1
	var lowest_ratio := 2.0
	for i in range(heroes.size()):
		if heroes[i]["hp"] > 0:
			var ratio := float(heroes[i]["hp"]) / float(heroes[i]["max_hp"])
			if ratio < lowest_ratio:
				lowest_ratio = ratio
				chosen = i
	return chosen

func _spawn_oath_eater() -> void:
	if boss_spawned:
		return
	boss_spawned = true
	enemies.append({"name":"Oath-Eater","role":"boss","hp":240,"max_hp":240,"alive":true,"element":"Gölge","weakness":"Işık","break":0,"break_max":90,"broken":false,"phase":1,"intent":"Yemin Damgası","damage":17,"mark_target":_first_living_hero()})
	selected_enemy_index = enemies.size() - 1
	_log("BOSS: OATH-EATER ortaya çıktı! Yemin Damgası hedefi sıradaki saldırıda ağır baskı altında kalacak.")
	_refresh_ui()

func _damage_enemy(index: int, amount: int) -> void:
	if index < 0 or index >= enemies.size() or not enemies[index]["alive"]:
		return
	var hero_element := String(heroes[active_hero_index].get("element", ""))
	var final_damage := amount
	if hero_element == String(enemies[index].get("weakness", "")):
		final_damage = int(round(amount * 1.5))
		_log("ELEMENT AVANTAJI! %s zayıflığına vuruldu: %d hasar." % [enemies[index]["name"], final_damage])
	else:
		_log("%s hedefine %d hasar." % [enemies[index]["name"], final_damage])
	if not using_ultimate and active_hero_index >= 0 and active_hero_index < heroes.size():
		heroes[active_hero_index]["ultimate"] = mini(100, int(heroes[active_hero_index]["ultimate"]) + 18)
		var break_bonus := int(heroes[active_hero_index].get("skill_bonuses", {}).get("break_bonus", 0))
		if break_bonus > 0:
			final_damage = int(round(float(final_damage) * (1.0 + float(break_bonus) / 100.0)))
	var shield_points := int(enemies[index].get("shield", 0))
	if shield_points > 0:
		var absorbed := mini(shield_points, final_damage)
		enemies[index]["shield"] = shield_points - absorbed
		final_damage -= absorbed
		_log("%s kalkanı %d hasarı engelledi." % [enemies[index]["name"], absorbed])
	enemies[index]["hp"] = maxi(0, int(enemies[index]["hp"]) - final_damage)
	enemies[index]["break"] = mini(int(enemies[index]["break_max"]), int(enemies[index]["break"]) + maxi(5, int(final_damage * 0.45)))
	if enemies[index]["break"] >= enemies[index]["break_max"] and enemies[index]["alive"]:
		enemies[index]["broken"] = true
		enemies[index]["break"] = 0
		_log("%s DENGESİ KIRILDI! Bir sonraki turunu kaybedecek." % enemies[index]["name"])
	if enemies[index].get("role", "") == "boss" and int(enemies[index]["phase"]) == 1 and int(enemies[index]["hp"]) <= int(enemies[index]["max_hp"]) / 2:
		enemies[index]["phase"] = 2
		enemies[index]["break_max"] = 110
		enemies[index]["intent"] = "Yankı Dalgası"
		_log("OATH-EATER İKİNCİ FAZA GEÇTİ! Denge ölçeri güçlendi; alan yankısı başladı.")
	if enemies[index]["hp"] == 0:
		enemies[index]["alive"] = false
		_log("%s etkisiz hâle geldi." % enemies[index]["name"])
		if selected_enemy_index == index:
			selected_enemy_index = _first_living_enemy()
	if _first_living_enemy() == -1 and not boss_spawned:
		_spawn_oath_eater()

func _first_living_enemy() -> int:
	for i in range(enemies.size()):
		if enemies[i]["alive"]:
			return i
	return -1

func _first_living_hero() -> int:
	for i in range(heroes.size()):
		if heroes[i]["hp"] > 0:
			return i
	return -1

func _can_player_act() -> bool:
	return not battle_finished and active_hero_index >= 0 and active_hero_index < heroes.size() and heroes[active_hero_index]["hp"] > 0

func _check_battle_end() -> bool:
	if _first_living_enemy() == -1:
		if not boss_spawned:
			_spawn_oath_eater()
			return false
		_finish_battle(true)
		return true
	if _first_living_hero() == -1:
		_finish_battle(false)
		return true
	return false

func _finish_battle(victory: bool) -> void:
	battle_finished = true
	if victory:
		_log("Zafer! İlk savaş prototipi tamamlandı.")
		if not battle_rewards_granted:
			battle_rewards_granted = true
			# The Ash Pass prototype reuses the Oath-Eater combat scene, but it is
			# not the canonical Oath-Eater boss reward source. Keep its rewards
			# separate so this early encounter cannot consume the main-quest loot.
			var is_ash_pass_encounter := bool(GameSession.story_flags.get("ash_pass_first_encounter_started", false))
			var reward_source := "ash_pass_first_encounter" if is_ash_pass_encounter else "oath_eater_trial"
			var rewards: Dictionary = GameSession.claim_battle_completion_rewards(reward_source, 180, 90, 5)
			var reward_lines: Array[String] = ["KAZANILAN ÖDÜLLER"]
			reward_lines.append("%d ortak XP  •  %d Soluk Akçe  •  %d Yankı Kristali" % [rewards["xp_each"], rewards["embers"], rewards["dusk_shards"]])
			_log("GANİMET: %d ortak XP • %d Soluk Akçe • %d Yankı Kristali" % [rewards["xp_each"], rewards["embers"], rewards["dusk_shards"]])
			for level_up in rewards["level_ups"]:
				_log("ORTAK SEVİYE %d%s" % [level_up["level"], " • Ustalık dönüm noktası!" if level_up["milestone"] else ""])
			var fixed_loot: Dictionary = GameSession.claim_fixed_battle_loot("oath_eater_trial") if not is_ash_pass_encounter else {"items": [], "soluk_akce": 0, "yanki_kristali": 0}
			if not fixed_loot["items"].is_empty():
				var catalog: Dictionary = GameSession.get_equipment_catalog()
				var item_names: Array[String] = []
				for item_id in fixed_loot["items"]:
					item_names.append(String(catalog.get(item_id, {}).get("name", item_id)))
				reward_lines.append("Sabit eşya: " + ", ".join(item_names))
				_log("SABİT GANİMET: " + ", ".join(item_names))
			if int(fixed_loot["soluk_akce"]) > 0 or int(fixed_loot["yanki_kristali"]) > 0:
				reward_lines.append("Ek ödül: %d Soluk Akçe • %d Yankı Kristali" % [fixed_loot["soluk_akce"], fixed_loot["yanki_kristali"]])
				_log("İLK ZAFER EK ÖDÜLÜ: %d Soluk Akçe • %d Yankı Kristali" % [fixed_loot["soluk_akce"], fixed_loot["yanki_kristali"]])
			if int(rewards["xp_each"]) == 0 and int(rewards["embers"]) == 0 and int(rewards["dusk_shards"]) == 0 and fixed_loot["items"].is_empty():
				reward_lines.append("Bu savaşın sabit ödülleri daha önce alınmış.")
			result_summary_label.text = "\n".join(reward_lines)
			result_summary_label.visible = true
		turn_label.text = "ZAFER — Ödüller kazanıldı."
		if bool(GameSession.story_flags.get("ash_pass_first_encounter_started", false)):
			GameSession.set_story_flag("ash_pass_first_encounter_complete")
			next_button.text = "KÜL GEÇİDİNE DÖN"
	else:
		_log("Ekip yenildi. Yeniden deneyebilirsin.")
		turn_label.text = "YENİLGİ — Ekibini yeniden dene."
		result_summary_label.text = "Bu karşılaşma tamamlanmadı. Ekibini yeniden deneyebilirsin."
		result_summary_label.visible = true
	_refresh_ui()

func _on_retry_pressed() -> void:
	if battle_finished and _first_living_enemy() == -1 and bool(GameSession.story_flags.get("ash_pass_first_encounter_started", false)):
		GameSession.story_flags.erase("ash_pass_first_encounter_started")
		GameSession.save_game()
		get_tree().change_scene_to_file("res://scenes/campaign_world.tscn")
		return
	get_tree().reload_current_scene()

func _log(message: String) -> void:
	if is_instance_valid(log_label):
		log_label.append_text(message + "\n")
