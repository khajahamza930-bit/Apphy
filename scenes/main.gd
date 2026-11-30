extends Node2D

var score = 0
var score_at_level_start = 0   # score when this level began
var total_apples = 0
var game_over = false
var is_changing_level = false

# all your levels in order (paste your real paths here)
var level_paths = [
	"res://scenes/levels/level1.tscn",
	"res://scenes/levels/level2.tscn",
]
var current_level = 0   # 0 = level1, 1 = level2

# the level scene inside Main
@onready var level = $level1
# your label (the name is spelled ScoreLable in your scene)
@onready var score_label = $HUD/ScorePanel/ScoreLable

func _ready():
	setup_level()
	update_label()

func setup_level():
	# connect the exit
	var exit = level.get_node_or_null("Exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)

	# connect the enemies
	var enemies = level.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)

	# connect the apples (counted for this level only)
	total_apples = 0
	var apples = level.get_node_or_null("Apples")
	if apples:
		total_apples = apples.get_child_count()
		for apple in apples.get_children():
			apple.collected.connect(_on_apple_collected)

func load_level(index):
	# check the file exists before we remove anything
	var path = level_paths[index]
	if not ResourceLoader.exists(path):
		print("Level file not found: ", path)
		return false

	# load the new level first
	var packed_level = load(path)
	var new_level = packed_level.instantiate()

	# remove the old level
	remove_child(level)
	level.queue_free()

	# add the new level
	level = new_level
	add_child(level)
	move_child(level, 0)   # keep it behind the HUD

	# reset for the new level
	game_over = false
	is_changing_level = false
	Engine.time_scale = 1

	setup_level()
	update_label()
	return true

# ---------------------------
# SIGNAL HANDLERS
# ---------------------------
func _on_exit_body_entered(body: Node2D) -> void:
	# only the player can use the exit
	if not body.has_method("die"):
		return
	# stop if we are already changing level
	if is_changing_level:
		return
	is_changing_level = true

	print("Level complete")
	# wait until the physics step ends before changing the scene
	call_deferred("go_to_next_level")

func go_to_next_level():
	# no more levels left
	if current_level + 1 >= level_paths.size():
		print("You finished all levels!")
		is_changing_level = false
		return

	# try to load the next level
	var loaded = load_level(current_level + 1)
	if loaded:
		current_level += 1
		score_at_level_start = score
	else:
		# file missing, stay in this level
		is_changing_level = false

func _on_apple_collected():
	score += 1
	print("Apple collected: ", score, "/", total_apples)
	update_label()

	if score - score_at_level_start >= total_apples:
		print("You collected all apples in this level!")

func _on_player_died(body):
	# stop if the player is already dead
	if game_over:
		return
	game_over = true

	body.die()
	Engine.time_scale = 0.5

	# wait 0.6 real seconds, then restart this level only
	await get_tree().create_timer(0.6, true, false, true).timeout
	score = score_at_level_start
	load_level(current_level)

# shows the score on the screen
func update_label():
	score_label.text = "SCORE:" + str(score)
