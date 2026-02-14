extends ParallaxBackground


func _ready() -> void:
	pass 


func _process(delta):
	scroll_offset.y += max(Global.player_speed,150)*0.6 * delta
	$leftLine.visible = Global.current_state == Global.GAME_STATES.PLAYING
	$rightLine.visible = Global.current_state == Global.GAME_STATES.PLAYING
