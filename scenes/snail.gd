extends Area2D

# main.gd listens to this signal
signal player_died(body)

# how fast the snail walks
const SPEED = 40.0

var direction = 1   # 1 = right, -1 = left

@onready var sprite = $AnimatedSprite2D
@onready var ray = $RayCast2D

func _ready():
	# connect only if it is not connected already
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	sprite.play("running")

func _process(delta):
	# turn around only when the ray touches a wall (not the player)
	if ray.is_colliding():
		var thing = ray.get_collider()
		if not thing.has_method("die"):
			turn_around()

	# move the snail
	position.x += direction * SPEED * delta

	# the snail picture faces left, so flip it when going right
	sprite.flip_h = direction > 0

func turn_around():
	direction = direction * -1
	# point the ray the new way and update it right now
	ray.target_position.x = 24 * direction
	ray.force_raycast_update()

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
		# player touched the side
		print("Player killed by snail")
		player_died.emit(body)
