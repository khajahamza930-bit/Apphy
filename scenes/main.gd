extends Node2D

var score = 0
var total_apples = 0
var game_over = false

# the level scene inside Main
@onready var level = $level1
# your label (the name is spelled ScoreLable in your scene)
@onready var score_label = $HUD/ScorePanel/ScoreLable

func _ready():
	setup_level()
	update_label()

func setup_level():
	
	# Connect Exit
	var exit = level.get_node_or_null("Exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)
	
	# connect the enemies
	var enemies = level.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)

	# connect the apples
	var apples = level.get_node_or_null("Apples")
	if apples:
		total_apples = apples.get_child_count()
		for apple in apples.get_children():
			apple.collected.connect(_on_apple_collected)

# ---------------------------
# SIGNAL HANDLERS
# ---------------------------
func _on_exit_body_entered(body: Node2D) ->void:
	print(body)
	level += 1


func _on_apple_collected():
	score += 1
	print("Apple collected: ", score, "/", total_apples)
	update_label()

	if score >= total_apples:
		print("You collected all apples!")

func _on_player_died(body):
	# stop if the player is already dead
	if game_over:
		return
	game_over = true

	body.die()
	Engine.time_scale = 0.5

	# wait 0.6 real seconds, then restart
	await get_tree().create_timer(0.6, true, false, true).timeout
	Engine.time_scale = 1
	get_tree().reload_current_scene()

# shows the score on the screen
func update_label():
	score_label.text = "SCORE:" + str(score)
