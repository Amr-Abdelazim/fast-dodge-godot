extends Node2D

@export var Enemy:Array[PackedScene]
var spawnPos:Vector2
var screen:Vector2
var typeIdx = 0
var waveIdx = 0
var waves = [
	"lmrqcemmccqrceemmllrrccerelqmcrmeqlmreccqrceemmllrrccerelqmcrmeqlmrerrccerelqmcrmeqlmreccqrceemmllrrccerelqmcrmeqlmre"
]
func lane(i):
	var part = screen.x/3
	return i*part + part*0.5

func _ready() -> void:
	screen = get_viewport_rect().size
	
	
var timeWindow = 2
var time = 0
var decreaseWindowRate = 0.01


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time+=delta
	timeWindow = max(0.6,timeWindow - decreaseWindowRate * delta)
	if time>=timeWindow :
		time=0
		timeToSpawn()

func spawn(E,ln):
	var enemy =E.instantiate()
	spawnPos = Vector2(ln,0)
	enemy.position = spawnPos
	get_parent().add_child(enemy)

func selected_spawn(type):
	if type == 'l':
		spawn(Enemy[2],lane(1))
		spawn(Enemy[2],lane(2))
	if type == 'r':
		spawn(Enemy[2],lane(0))
		spawn(Enemy[2],lane(1))
	if type == 'm':
		spawn(Enemy[2],lane(0))
		spawn(Enemy[2],lane(2))
	if type == 'q':
		spawn(Enemy.pick_random(),lane([0,1].pick_random()))
		spawn(Enemy[2],lane(2))
	if type == 'e':
		spawn(Enemy[2],lane(0))
		spawn(Enemy.pick_random(),lane([2,1].pick_random()))
	if type == 'c':
		spawn(Enemy[2],lane(1))
		spawn(Enemy.pick_random(),lane([2,0].pick_random()))
		

func timeToSpawn():
	if Enemy.is_empty():
		return
	if typeIdx >= waves[waveIdx].length():
		waveIdx+=1
		typeIdx = 0
	if waveIdx >= waves.size():
		waveIdx = 0
		typeIdx = 0
	selected_spawn(waves[waveIdx][typeIdx])
	typeIdx+=1
