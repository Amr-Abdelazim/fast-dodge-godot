extends "res://Scripts/enemy.gd"

var angleOffset = 0
var angleSpeed = 150
var screen:Vector2

func lane(i):
	var part = screen.x/3
	return i*part + part*0.5

func _ready() -> void:
	super._ready()
	screen = get_viewport_rect().size

func move(delta):
	if position.x == lane(0):
		angleOffset=0
		angleSpeed = abs(angleSpeed)*-1
	if position.x == lane(2):
		angleOffset=0
		angleSpeed = abs(angleSpeed)
 
	angleOffset+= angleSpeed * delta
	if abs(angleOffset)>45 :
		angleOffset-= angleSpeed * delta
	var rad_angle = deg_to_rad(angleOffset)
	
	speed = Global.player_speed * 0.7
	position += direction.rotated(rad_angle).normalized() * speed * delta
	position.x = clamp(position.x,lane(0),lane(2))
