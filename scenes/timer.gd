extends Timer

func _ready():
	# connect only if not already connected
	if not timeout.is_connected(_on_timeout):
		timeout.connect(_on_timeout)

func _on_timeout():
	# put the game speed back to normal and restart the level
	Engine.time_scale = 1
	get_tree().reload_current_scene()
