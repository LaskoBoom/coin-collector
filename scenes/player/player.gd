extends CharacterBody2D

const WALK_SPEED = 300.00
const SPRINT_SPEED = 600.00


func _physics_process(delta: float) -> void: 
	var current_speed = WALK_SPEED
	if Input.is_action_pressed("sprint"):
		current_speed = SPRINT_SPEED
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * current_speed
	move_and_slide()
