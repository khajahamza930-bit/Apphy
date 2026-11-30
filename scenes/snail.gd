extends Area2D

# how fast the snail walks
const SPEED = 40.0

var direction = 1   # 1 = right, -1 = left

@onready var sprite = $AnimatedSprite2D
@onready var timer = $Timer
@onready var ray = $RayCast2D

func _ready():
	# stop the timer, it should only start when the player is hit
	timer.stop()
	timer.one_shot = true
	timer.wait_time = 0.6
	# connect the signal only if it is not connected already
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	sprite.play("running")

func _process(delta):
	# turn around when the ray touches a wall
	if ray.is_colliding():
		direction = direction * -1

	# make the ray look in the walking direction
	ray.target_position.x = 24 * direction

	# move the snail
	position.x += direction * SPEED * delta

	# the snail picture faces left, so flip it when going right
	sprite.flip_h = direction > 0

func _on_body_entered(body):
	# only react to the player (it has a die function)
	if not body.has_method("die"):
		return

	# player jumps on top of the snail, so the snail dies
	if body.velocity.y > 0 and body.position.y < position.y - 5:
		body.velocity.y = -300   # small bounce
		print("Snail killed")
		queue_free()
	else:
		# player touched the side, so the player dies
		print("Player killed by snail")
		body.die()
		Engine.time_scale = 0.5
		timer.start()
