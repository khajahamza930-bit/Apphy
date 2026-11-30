extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function
	
	
	# Call every frame. 'delta' is the elapsed time since the previous
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	animated_sprite_2d.animation = "collected"
