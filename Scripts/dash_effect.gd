extends Node2D

func _ready():
	$AnimatedSprite2D.sprite_frames.set_animation_loop($AnimatedSprite2D.animation, false)
	$AnimatedSprite2D.play()

func _on_animated_sprite_2d_animation_finished():
	queue_free()
