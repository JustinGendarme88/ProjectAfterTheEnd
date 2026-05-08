extends CharacterBody2D

@export var speed: float = 180.0

func _physics_process(delta):
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")

	if dialogue_ui and dialogue_ui.is_open():
		velocity = Vector2.ZERO
		move_and_slide()
		return
		
	var direction = Vector2.ZERO

	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	if direction != Vector2.ZERO:
		direction = direction.normalized()

	velocity = direction * speed
	move_and_slide()
