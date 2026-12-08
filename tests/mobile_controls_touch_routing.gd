extends SceneTree

const MOBILE_CONTROLS_SCENE = preload("res://scenes/mobile_controls.tscn")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var controls := MOBILE_CONTROLS_SCENE.instantiate() as Control
	assert(controls != null, "Mobile controls scene must instantiate.")
	root.add_child(controls)
	await process_frame

	assert(
		controls.mouse_filter == Control.MOUSE_FILTER_IGNORE,
		"Full-screen mobile controls must not intercept GUI touches intended for interaction buttons."
	)
	assert(
		controls.has_method("get_movement_vector"),
		"Mobile controls must preserve the joystick movement API."
	)
	assert(
		controls.get_movement_vector() == Vector2.ZERO,
		"Joystick must start in the neutral position."
	)

	controls.queue_free()
	print("PASS: mobile controls preserve joystick behavior without blocking GUI touch buttons.")
	quit(0)
