
extends Camera3D

@export var follow_speed = 5.0

var target_position
var shake_strength = 0.0
var shake_duration = 0.0

func _ready():
	target_position = get_parent().global_position + Vector3(0, 10, 12)

func _process(delta):
	var desired_position = get_parent().global_position + Vector3(0, 10, 12)
	global_position = global_position.lerp(desired_position, follow_speed * delta)

	if shake_duration > 0:
		shake_duration -= delta

		var offset = Vector3(
			randf_range(-1.0, 1.0),
			randf_range(-1.0, 1.0),
			randf_range(-1.0, 1.0)
		) * shake_strength

		global_position += offset
	else:
		shake_strength = 0.0

	look_at(get_parent().global_position, Vector3.UP)

func shake_camera(strength: float, duration: float):
	shake_strength = strength
	shake_duration = duration
