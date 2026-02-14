extends Area2D


@export var DeathEffect:PackedScene
@export var Coin:PackedScene 
@export var score_value := 10
@onready var sprite = $Sprite2D
var flash_time := 0.1

var speed = Global.player_speed
var direction:Vector2 = Vector2.DOWN
var isEnteredScreen:bool = false
@export var health=1

func move(delta):
	speed = Global.player_speed
	position += direction.normalized() * speed * delta

func _ready() -> void:
	sprite.material = sprite.material.duplicate()


func _process(delta: float) -> void:
	if is_queued_for_deletion():
		return
	move(delta)

func hit():
	health-=1
	flash()
	if health <=0:
		destroy()
	

func flash():
	sprite.material.set_shader_parameter("flash_amount", 1.0)
	await get_tree().create_timer(flash_time).timeout
	sprite.material.set_shader_parameter("flash_amount", 0.0)

func destroy():
	Global.add_score(score_value)
	for i in range(5):
		var coin = Coin.instantiate()
		coin.position = position
		get_parent().add_child(coin)
	var effect = DeathEffect.instantiate()
	effect.position = position
	get_parent().add_child(effect)
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited():
	if isEnteredScreen:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	isEnteredScreen = true
