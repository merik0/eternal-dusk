extends Control

@export var joystick_radius: float = 92.0
@export var knob_radius: float = 38.0
@export var edge_margin: float = 34.0

var movement_vector: Vector2 = Vector2.ZERO
var _active_touch: int = -1
var _joystick_center: Vector2 = Vector2.ZERO
var _knob_position: Vector2 = Vector2.ZERO

func _ready() -> void:
	add_to_group("mobile_controls")
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_joystick_center = Vector2(edge_margin + joystick_radius, size.y - edge_margin - joystick_radius)
	_knob_position = _joystick_center
	queue_redraw()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_update_joystick_center()
		queue_redraw()

func _update_joystick_center() -> void:
	_joystick_center = Vector2(edge_margin + joystick_radius, size.y - edge_margin - joystick_radius)
	if _active_touch == -1:
		_knob_position = _joystick_center

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _active_touch == -1 and _is_in_joystick_area(event.position):
			_active_touch = event.index
			_update_stick(event.position)
			get_viewport().set_input_as_handled()
		elif not event.pressed and event.index == _active_touch:
			_release_stick()
			get_viewport().set_input_as_handled()
	elif event is InputEventScreenDrag and event.index == _active_touch:
		_update_stick(event.position)
		get_viewport().set_input_as_handled()

func get_movement_vector() -> Vector2:
	return movement_vector

func _is_in_joystick_area(point: Vector2) -> bool:
	return point.x <= size.x * 0.5 and point.y >= size.y * 0.45

func _update_stick(point: Vector2) -> void:
	var offset := point - _joystick_center
	if offset.length() > joystick_radius:
		offset = offset.normalized() * joystick_radius
	_knob_position = _joystick_center + offset
	movement_vector = offset / joystick_radius
	queue_redraw()

func _release_stick() -> void:
	_active_touch = -1
	movement_vector = Vector2.ZERO
	_knob_position = _joystick_center
	queue_redraw()

func _draw() -> void:
	if size.x <= 0.0 or size.y <= 0.0:
		return
	draw_circle(_joystick_center, joystick_radius, Color(0.08, 0.10, 0.15, 0.42))
	draw_arc(_joystick_center, joystick_radius, 0.0, TAU, 48, Color(0.75, 0.8, 0.9, 0.55), 3.0)
	draw_circle(_knob_position, knob_radius, Color(0.55, 0.62, 0.75, 0.82))
	draw_arc(_knob_position, knob_radius, 0.0, TAU, 40, Color(0.92, 0.94, 1.0, 0.9), 2.0)
