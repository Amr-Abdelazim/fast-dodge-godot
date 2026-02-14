extends Node2D


var gameplay_root: Node = null


var score_timer := 0.0
var score_per_second := 5



func _ready() -> void:
	Global.state_changed.connect(on_game_state_changed)
	on_game_state_changed(Global.current_state)




func on_game_state_changed(state):
	print(state)
	if state == Global.GAME_STATES.PLAYING:
		gameplay_root = preload("res://Scenes/playing_root.tscn").instantiate()
		get_tree().current_scene.add_child(gameplay_root)
	else:
		if gameplay_root:
			gameplay_root.queue_free()
			gameplay_root = null

func _process(delta):
	if Global.game_over:
		return

	score_timer += delta

	if score_timer >= 1.0:
		Global.add_score(score_per_second)
		score_timer = 0.0
