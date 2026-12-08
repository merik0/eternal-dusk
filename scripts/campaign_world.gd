extends Node3D

@onready var player: CharacterBody3D = $Player
@onready var hint: Label = $CanvasLayer/Hint
@onready var objective_label: Label = $CanvasLayer/QuestObjective
@onready var canvas_layer: CanvasLayer = $CanvasLayer

var quest_journal_button: Button
var quest_journal_panel: PanelContainer
var quest_journal_content: Label

const REGION_ID := "ash_pass"


func _configure_mobile_hud() -> void:
	for label in [hint, objective_label, $CanvasLayer/RegionTitle]:
		label.anchor_right = 1.0
		label.offset_right = -24.0
	quest_journal_button = null


func _ready() -> void:
	_build_environment_details()
	_configure_mobile_hud()
	_restore_checkpoint()
	if not GameSession.has_campaign_checkpoint():
		_save_checkpoint()
	hint.text = "Kül Geçidi • Harabeleri keşfet ve kontrol noktasından geçerek ilerlemeni kaydet."
	_build_quest_journal()
	refresh_quest_objective()
	_resume_pending_encounter()

func _resume_pending_encounter() -> void:
	if bool(GameSession.story_flags.get("ash_pass_first_encounter_started", false)) and not bool(GameSession.story_flags.get("ash_pass_first_encounter_complete", false)):
		call_deferred("_open_pending_encounter")

func _open_pending_encounter() -> void:
	if ResourceLoader.exists("res://scenes/combat.tscn"):
		get_tree().change_scene_to_file("res://scenes/combat.tscn")
	else:
		push_warning("Pending Ash Pass encounter could not resume: combat scene is missing.")

func refresh_quest_objective() -> void:
	var flags: Dictionary = GameSession.story_flags
	if bool(flags.get("ash_pass_first_encounter_complete", false)):
		objective_label.text = "GÖREV TAMAMLANDI • Kül Geçidi'ndeki ilk karşılaşma sona erdi."
	elif bool(flags.get("ash_pass_waystone_task_complete", false)):
		objective_label.text = "HEDEF: İlerideki karanlık alana ilerle."
	elif bool(flags.get("ash_pass_ancient_inscription_found", false)):
		objective_label.text = "HEDEF: Kadim Yazıt'ı Yol Bekçisi'ne göster."
	elif bool(flags.get("ash_pass_waystone_task_started", false)):
		objective_label.text = "HEDEF: Kül Geçidi'nin kuzeyindeki Kadim Yazıt'ı bul."
	else:
		objective_label.text = "HEDEF: Yol Bekçisi ile konuş."
	_refresh_quest_journal_content()

func _build_quest_journal() -> void:
	quest_journal_button = Button.new()
	quest_journal_button.name = "QuestJournalButton"
	quest_journal_button.text = "GÖREVLER"
	quest_journal_button.custom_minimum_size = Vector2(156, 54)
	quest_journal_button.anchor_left = 1.0
	quest_journal_button.anchor_right = 1.0
	quest_journal_button.offset_left = -180
	quest_journal_button.offset_right = -24
	quest_journal_button.offset_top = 20
	quest_journal_button.offset_bottom = 74
	canvas_layer.add_child(quest_journal_button)
	quest_journal_button.pressed.connect(_toggle_quest_journal)

	quest_journal_panel = PanelContainer.new()
	quest_journal_panel.name = "QuestJournalPanel"
	quest_journal_panel.anchor_left = 0.06
	quest_journal_panel.anchor_top = 0.24
	quest_journal_panel.anchor_right = 0.94
	quest_journal_panel.anchor_bottom = 0.76
	quest_journal_panel.offset_left = 0
	quest_journal_panel.offset_top = 0
	quest_journal_panel.offset_right = 0
	quest_journal_panel.offset_bottom = 0
	quest_journal_panel.visible = false
	quest_journal_panel.z_index = 30
	canvas_layer.add_child(quest_journal_panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	quest_journal_panel.add_child(layout)
	var title := Label.new()
	title.text = "GÖREV GÜNLÜĞÜ"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 24)
	layout.add_child(title)
	quest_journal_content = Label.new()
	quest_journal_content.name = "QuestJournalContent"
	quest_journal_content.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	quest_journal_content.custom_minimum_size = Vector2(0, 230)
	quest_journal_content.add_theme_font_size_override("font_size", 18)
	layout.add_child(quest_journal_content)
	var close_button := Button.new()
	close_button.text = "KAPAT"
	close_button.custom_minimum_size = Vector2(0, 54)
	layout.add_child(close_button)
	close_button.pressed.connect(_toggle_quest_journal)

func _toggle_quest_journal() -> void:
	if not is_instance_valid(quest_journal_panel):
		return
	quest_journal_panel.visible = not quest_journal_panel.visible
	if is_instance_valid(quest_journal_button):
		quest_journal_button.visible = not quest_journal_panel.visible
	_refresh_quest_journal_content()

func _refresh_quest_journal_content() -> void:
	if not is_instance_valid(quest_journal_content):
		return
	var flags: Dictionary = GameSession.story_flags
	var lines: Array[String] = ["Kül Geçidi — İlk İzler", ""]
	if bool(flags.get("ash_pass_waystone_task_started", false)):
		lines.append("✓ Yol Bekçisi ile konuşuldu")
	else:
		lines.append("○ Yol Bekçisi ile konuş")
	if bool(flags.get("ash_pass_ancient_inscription_found", false)):
		lines.append("✓ Kadim Yazıt incelendi")
	else:
		lines.append("○ Kadim Yazıtı bul ve incele")
	if bool(flags.get("ash_pass_waystone_task_complete", false)):
		lines.append("✓ Yazıt Yol Bekçisi’ne gösterildi")
	else:
		lines.append("○ Yazıtı Yol Bekçisi’ne göster")
	if bool(flags.get("ash_pass_first_encounter_complete", false)):
		lines.append("✓ İlk karşılaşma tamamlandı")
	elif bool(flags.get("ash_pass_waystone_task_complete", false)):
		lines.append("○ İlerideki karanlık alana ulaş")
	lines.append("")
	lines.append("Günlük, hikâye ilerledikçe güncellenir.")
	quest_journal_content.text = "\n".join(lines)

func _build_environment_details() -> void:
	var stone_material := StandardMaterial3D.new()
	stone_material.albedo_color = Color(0.19, 0.21, 0.23)
	stone_material.roughness = 1.0
	var dark_stone := StandardMaterial3D.new()
	dark_stone.albedo_color = Color(0.09, 0.12, 0.15)
	dark_stone.roughness = 1.0
	var wood_material := StandardMaterial3D.new()
	wood_material.albedo_color = Color(0.16, 0.10, 0.065)
	wood_material.roughness = 0.9
	var glow_material := StandardMaterial3D.new()
	glow_material.albedo_color = Color(0.8, 0.48, 0.18)
	glow_material.emission_enabled = true
	glow_material.emission = Color(0.8, 0.28, 0.06)
	glow_material.emission_energy_multiplier = 1.4

	# Broken standing stones frame the route without blocking the player.
	for stone_data in [
		[Vector3(-8, 1.1, -5), Vector3(1.0, 2.2, 0.8)],
		[Vector3(8, 1.4, -9), Vector3(0.8, 2.8, 0.8)],
		[Vector3(-11, 0.8, 7), Vector3(1.6, 1.6, 1.2)],
		[Vector3(12, 0.9, 5), Vector3(1.4, 1.8, 1.0)],
		[Vector3(-5, 0.65, -16), Vector3(1.4, 1.3, 1.1)],
		[Vector3(5, 0.7, -19), Vector3(1.2, 1.4, 1.0)]
	]:
		var stone := MeshInstance3D.new()
		var box_mesh := BoxMesh.new()
		box_mesh.size = stone_data[1]
		stone.mesh = box_mesh
		stone.position = stone_data[0]
		stone.rotation.y = randf_range(-0.35, 0.35)
		stone.material_override = stone_material
		add_child(stone)

	# Low, dark rock clusters add silhouette and depth along the pass.
	for rock_data in [
		[Vector3(-15, 0.45, -12), Vector3(3.5, 0.9, 2.4)],
		[Vector3(16, 0.55, -3), Vector3(4.0, 1.1, 3.0)],
		[Vector3(-17, 0.5, 13), Vector3(4.5, 1.0, 3.2)],
		[Vector3(17, 0.45, 16), Vector3(3.5, 0.9, 2.8)]
	]:
		var rock := MeshInstance3D.new()
		var sphere_mesh := SphereMesh.new()
		sphere_mesh.radius = 1.0
		sphere_mesh.height = 1.8
		rock.mesh = sphere_mesh
		rock.scale = rock_data[1] * 0.5
		rock.position = rock_data[0]
		rock.material_override = dark_stone
		add_child(rock)

	# Ruined timber lanterns mark the safe path with warm emissive light.
	for lantern_position in [Vector3(-3.2, 0, -4), Vector3(3.2, 0, -13), Vector3(-3.2, 0, -23)]:
		var post := MeshInstance3D.new()
		var post_mesh := CylinderMesh.new()
		post_mesh.top_radius = 0.09
		post_mesh.bottom_radius = 0.14
		post_mesh.height = 2.0
		post.mesh = post_mesh
		post.position = lantern_position + Vector3(0, 1.0, 0)
		post.material_override = wood_material
		add_child(post)
		var flame := MeshInstance3D.new()
		var flame_mesh := SphereMesh.new()
		flame_mesh.radius = 0.22
		flame_mesh.height = 0.44
		flame.mesh = flame_mesh
		flame.position = lantern_position + Vector3(0, 2.1, 0)
		flame.material_override = glow_material
		add_child(flame)
		var light := OmniLight3D.new()
		light.position = lantern_position + Vector3(0, 2.25, 0)
		light.light_color = Color(1.0, 0.55, 0.25)
		light.light_energy = 0.7
		light.omni_range = 7.0
		add_child(light)

func _restore_checkpoint() -> void:
	var checkpoint := GameSession.get_campaign_checkpoint()
	if String(checkpoint.get("region_id", "")) != REGION_ID:
		return
	var saved_position: Variant = checkpoint.get("world_position", [])
	if saved_position is Array and saved_position.size() == 3:
		player.global_position = Vector3(float(saved_position[0]), float(saved_position[1]), float(saved_position[2]))

func _save_checkpoint() -> void:
	GameSession.set_campaign_checkpoint(
		"ash_pass_entry",
		REGION_ID,
		"res://scenes/campaign_world.tscn",
		player.global_position,
		GameSession.story_flags
	)

func save_checkpoint_at(position: Vector3) -> void:
	player.global_position = position
	_save_checkpoint()
	hint.text = "İlerlemen kaydedildi."
	refresh_quest_objective()
