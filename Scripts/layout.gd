@tool
extends CanvasLayer






@export var BUTTON_HEIGHT:float = 300
var Y_POS:float = 0

func lane(pos,screen):
	var part = screen.x/3;
	return pos*part+0.5*part

func _setup():
	var buttons = [
	$LeftBtn,
	$ShootBtn,
	$RightBtn
	]
	Y_POS = get_viewport().get_visible_rect().size.y - BUTTON_HEIGHT*0.5
	var screen = get_viewport().get_visible_rect().size
	for i in range(buttons.size()):
		buttons[i].position = Vector2(lane(i,screen),Y_POS)
		var touch_btn = buttons[i].get_node("Touch") as TouchScreenButton
		if touch_btn.shape == null:
			touch_btn.shape = RectangleShape2D.new()
		(touch_btn.shape as RectangleShape2D).size = Vector2(screen.x/3 as float, BUTTON_HEIGHT)
		buttons[i].get_node("Sprite2D").position = Vector2.ZERO
		buttons[i].get_node("Touch").position = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup()
	
func _notification(what):
	if Engine.is_editor_hint() and what == NOTIFICATION_PROCESS:
		_setup()	
