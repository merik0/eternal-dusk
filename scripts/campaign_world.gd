extends Node3D

@onready var player: CharacterBody3D = $Player
@onready var hint: Label = $CanvasLayer/Hint
@onready var objective_label: Label = $CanvasLayer/QuestObjective

const REGION_ID := "ash_pass"


func _ready() -> void:
	_build_environment_details()
	_restore_checkpoint()
	if not GameSession.has_campaign_checkpoint():
		_save_checkpoint()
	hint.text = "Kül Geçidi • Harabeleri keşfet ve kontrol noktasından geçerek ilerlemeni kaydet."
	refresh_quest_objective()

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
