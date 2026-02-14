extends CharacterBody2D

var base_speed := 600.0
var max_speed := 2200.0
var difficulty_time := 0.0
var cur_speed
var curLane = 1 # start and center
@export var BulletScene: PackedScene
@export var DashEffect: PackedScene
var screen


func change_speed(newSpeed):
	cur_speed = min(max_speed,newSpeed) 
	Global.player_speed = cur_speed

func lane(i):
	var part = screen.x/3
	return i*part+part*0.5

func _ready() -> void:
	screen = get_viewport_rect().size
	position.x = lane(curLane)
	change_speed(base_speed)


func move_right():
	if curLane>=2:
		return
	var effect =  DashEffect.instantiate()
	effect.position = position
	effect.get_node("AnimatedSprite2D").flip_h = true
	get_parent().add_child(effect)
	curLane += 1

func shoot():
	if !Global.fire_bullet():
		return
	var bullet = BulletScene.instantiate()
	bullet.position = position
	get_parent().add_child(bullet)
	

func move_left():
	if curLane<=0:
		return
	var effect =  DashEffect.instantiate()
	effect.position = position
	get_parent().add_child(effect)
	curLane -= 1



var speedX = 1700
func _physics_process(delta):
	position.x = move_toward(position.x, lane(curLane), speedX * delta)

func _process(delta: float) -> void:
	#print(Global.player_speed)
	difficulty_time+=delta
	change_speed( base_speed + (log(1 + difficulty_time*100) * 100))
	
	if Input.is_action_just_pressed("player_move_right"):
		move_right()
	if Input.is_action_just_pressed("player_move_left"):
		move_left()
	if Input.is_action_just_pressed("player_shoot"):
		shoot()
