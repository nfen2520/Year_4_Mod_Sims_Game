extends AnimatedSprite2D

enum direction{
	pos = 1, neg = 0
}

@export var speed : int = 3
@export var gox : bool = false
@export var goy : bool = false
@onready var me = self
var directiony = 80
var directionx = -60

func _ready():
	if gox:
		directionx = randi_range(50,100)
	else:
		directionx = randi_range(-100,-50)
	if goy:
		directiony = randi_range(50,100)
	else:
		directiony = randi_range(-100,-50)


func _process(delta):
	
	if global_position.x >= get_viewport_rect().size.x:
		directionx = directionx * -1
		me.flip_h = false
	if global_position.x <= 0.0:
		directionx = directionx * -1
		me.flip_h = true
	if global_position.y >= get_viewport_rect().size.y:
		directiony = directiony * -1
	if global_position.y <= 0.0:
		directiony = directiony * -1

	global_position.x += directionx * speed * delta
	global_position.y += directiony * speed * delta
