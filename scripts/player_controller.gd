extends CharacterBody3D

@export var move_speed: float = 4.5
@export var rotation_speed: float = 10.0
@export var gravity: float = 18.0

var _mobile_controls: Control

func _ready() -> void:
	# Wait one frame so the mobile UI has joined its group before looking it up.
	await get_tree().process_frame
	_mobile_controls = get_tree().get_first_node_in_group("mobile_controls") as Control

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	var input_vector := Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)

	if _mobile_controls != null and _mobile_controls.has_method("get_movement_vector"):
		var touch_vector: Vector2 = _mobile_controls.get_movement_vector()
		if touch_vector.length_squared() > 0.001:
			input_vector = touch_vector

	var direction := Vector3(input_vector.x, 0.0, input_vector.y)

	if direction.length_squared() > 0.001:
		direction = direction.normalized()
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed

		var target_rotation := atan2(-direction.x, -direction.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, rotation_speed * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 8.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, move_speed * 8.0 * delta)

	move_and_slide()
