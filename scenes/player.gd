extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -700.0

# gravity value comes from project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# becomes true when the player is killed
var is_dead = false

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound = $jumpsound
@onready var death_sound: AudioStreamPlayer2D = $DeathSound

func _physics_process(delta):
	# if dead, do nothing (no moving, no jumping)
	if is_dead:
		return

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

# call this function when something kills the player
func die():
	death_sound.play()
	# stop if already dead, so the message prints only once
	if is_dead:
		return
	is_dead = true
	print("Player is dead")
	velocity = Vector2.ZERO
	sprite.play("dying")
