extends CharacterBody2D

@export var move_speed: float = 115.0

func _physics_process(_delta: float) -> void:
	var input_direction := Vector2.ZERO
	input_direction.x = Input.get_axis("ui_left", "ui_right")
	input_direction.y = Input.get_axis("ui_up", "ui_down")
	if input_direction.length_squared() > 1.0:
		input_direction = input_direction.normalized()
	velocity = input_direction * move_speed
	move_and_slide()
