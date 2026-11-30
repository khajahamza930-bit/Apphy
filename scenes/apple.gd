extends Area2D

signal collected

# stops the apple from being collected twice
var is_collected = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collected_sound: AudioStreamPlayer2D = $CollectedSound

func _ready() -> void:
	# connect only if the editor has not connected it already
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# only the player can collect it
	if not body.has_method("die"):
		return
	if is_collected:
		return
	is_collected = true

	animated_sprite_2d.play("collected")
	collected_sound.play()
	collected.emit()

	# wait a moment so the animation and sound can play
	await get_tree().create_timer(0.5).timeout
	queue_free()
