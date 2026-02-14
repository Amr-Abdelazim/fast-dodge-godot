extends CanvasLayer



var main_menu: Control = null




func _ready() -> void:
	Global.state_changed.connect(on_game_state_changed)
	on_game_state_changed(Global.current_state)




func on_game_state_changed(state):
	print(state)
	if state == Global.GAME_STATES.MAIN_MENU:
		main_menu = preload("res://Scenes/UI/main_menu.tscn").instantiate()
		add_child(main_menu)
		print(main_menu)
		print(main_menu.visible)
		print(main_menu.size)
	else:
		if main_menu:
			main_menu.queue_free()
			main_menu=null

func _process(_delta):
	pass
