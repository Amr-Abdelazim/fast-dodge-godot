extends Area2D


var speed:float = 1900
var direction:Vector2 = Vector2.UP


func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	position += direction * speed * delta



func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		queue_free()
		area.hit()
