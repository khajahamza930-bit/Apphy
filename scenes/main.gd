
extends Node2D

var score: int = 0
var total_apples: int = 0
var game_over: bool = false

@onready var level: Node2D = $level1
@onready var score_label: Label = get_node_or_null("HUD/ScorePanel/ScoreLabel")


func _ready() -> void:
	print("Main scene started")

	if score_label == null:
		push_error("ScoreLabel not found! Check HUD/ScorePanel/ScoreLabel path.")
	else:
		print("ScoreLabel connected successfully")

	setup_level()


func setup_level() -> void:
	if level == null:
		push_error("level1 node not found!")
		return

	# Connect enemies
	var enemies = level.get_node_or_null("Enemies")

	if enemies:
		for enemy in enemies.get_children():
			if enemy.has_signal("player_died"):
				if not enemy.player_died.is_connected(_on_player_died):
					enemy.player_died.connect(_on_player_died)

	# Connect apples
	var apples = level.get_node_or_null("Apples")

	if apples:
		total_apples = apples.get_child_count()

		print("Total apples found: ", total_apples)

		for apple in apples.get_children():
			if apple.has_signal("collected"):
				if not apple.collected.is_connected(_on_apple_collected):
					apple.collected.connect(_on_apple_collected)
					print("Connected apple: ", apple.name)
			else:
				print("WARNING: No collected signal on ", apple.name)
	else:
		push_error("Apples node not found inside level1!")

	update_label()


# APPLE COLLECTION

func _on_apple_collected() -> void:
	score += 1

	print("APPLE COLLECTED!")
	print("CURRENT SCORE: ", score, "/", total_apples)

	update_label()

	if score >= total_apples:
		print("ALL APPLES COLLECTED!")


# SCOREBOARD

func update_label() -> void:
	if score_label:
		score_label.text = "SCORE: %d" % score


# PLAYER DEATH

func _on_player_died(body: Node2D) -> void:
	if game_over:
		return

	game_over = true

	body.die()
	Engine.time_scale = 0.5

	await get_tree().create_timer(0.6, true, false, true).timeout

	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
