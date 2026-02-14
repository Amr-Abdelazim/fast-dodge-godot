extends Area2D

var velocity: Vector2
var gravity_force := 1500.0
var bounce := 0.8 
var rotation_speed = 0.2
func _ready():
	velocity = Vector2(
		randf_range(-250, 250),
		randf_range(-400, -250)
	)

func _process(delta):
	velocity.y += gravity_force * delta
	rotation += velocity.x * delta * rotation_speed
	position += velocity * delta
	rotation_speed -= 0.02*delta
	rotation_speed=max(rotation_speed,0)
	var screen_size = get_viewport_rect().size
	screen_size.y-=400

	if position.x < 0:
		position.x = 0
		velocity.x *= -bounce

	if position.x > screen_size.x:
		position.x = screen_size.x
		velocity.x *= -bounce


	if position.y > screen_size.y:
		position.y = screen_size.y
		velocity.y *= -bounce

		if abs(velocity.y) < 50:
			velocity.y = 0


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		Global.add_money(1)
		queue_free()
