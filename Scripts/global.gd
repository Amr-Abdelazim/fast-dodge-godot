extends Node

signal score_changed(val)
signal max_score_changed(val)
signal money_changed(val)
signal gameover_changed(val)
signal state_changed(val)


enum GAME_STATES {
	MAIN_MENU,
	PLAYING,
	SHOPING,
	GAME_OVER
}

var current_state:GAME_STATES

var player_speed:float = 0.0
var max_score:int = 0
var score:int = 0
var money:int = 0
var bullets:int = 5
var bullet_cost:int = 10
var game_over:bool = false


func set_state(val:GAME_STATES):
	if current_state == val:
		return
	current_state = val
	emit_signal("state_changed",current_state)





func _ready() -> void:
	load_data()
	reset_run()
	set_state(GAME_STATES.MAIN_MENU)

func reset_run():
	score = 0
	game_over = false
	emit_signal("score_changed", score)

func can_afford(val)->int:
	return val <= money

func add_score(val:int):
	score+=val
	emit_signal("score_changed",score)
	if score>max_score:
		max_score=score
		emit_signal("max_score_changed",max_score)
	
func add_money(val:int):
	money+=val
	emit_signal("money_changed",money)

func fire_bullet()->bool:
	if bullets<=0:
		return false
	bullets -= 1
	return true
func buy_bullet()->bool:
	if money < bullet_cost :
		return false
	money -= bullet_cost
	bullets += 1
	return true
	
func set_game_over():
	if game_over:
		return

	game_over = true
	emit_signal("gameover_changed", game_over)

	save_data()

func save_data():
	var config = ConfigFile.new()
	config.set_value("player", "high_score", max_score)
	config.set_value("player", "money", money)
	config.save("user://save.cfg")


func load_data():
	var config = ConfigFile.new()
	if config.load("user://save.cfg") == OK:
		max_score = config.get_value("player", "high_score", 0)
		money = config.get_value("player", "money", 0)
		emit_signal("max_score_changed", max_score)
		emit_signal("money_changed", money)
