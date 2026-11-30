extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -700.0

# gravity value comes from project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound = $jumpsound

func _physics_process(delta):
	# add gravity when in the air
	if not is_on_floor():
		velocity.y += gravity * delta

	# jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	# left and right movement (-1, 0 or 1)
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
		sprite.flip_h = direction < 0   # face the way we move
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# choose the animation
	if not is_on_floor():
		sprite.play("jumping")
	elif direction != 0:
		sprite.play("running")
	else:
		sprite.play("idle")

	move_and_slide()

	# debug line, delete it after testing
	print(position.y, " ", is_on_floor(), " ", sprite.animation)
