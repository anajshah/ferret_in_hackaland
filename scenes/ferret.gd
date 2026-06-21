extends CharacterBody2D

const SPEED = 600.0

@onready var _animated_sprite = $AnimatedSprite2D

# Track the last direction the ferret moved
var was_facing_left: bool = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction != 0:
		if direction < 0:
			_animated_sprite.play("walking_left")
			was_facing_left = true # Remember we went left
		elif direction > 0:
			_animated_sprite.play("walking_right")
			was_facing_left = false # Remember we went right
	else:
		# No input! Check which idle animation to play based on our memory
		if was_facing_left:
			_animated_sprite.play("idle_left")
		else:
			_animated_sprite.play("idle_right")

	# Get the input direction and handle the movement/deceleration.
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
