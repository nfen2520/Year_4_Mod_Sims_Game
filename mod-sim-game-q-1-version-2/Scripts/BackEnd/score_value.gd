extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.picked_up.connect(add_score)
	SceneLoader.load_finished.connect(set_score)

func add_score(arg):
	var current = get_text()
	var value = int(current) + arg
	set_text(str(value))

func set_score():
	print("yo")
	var new_score = WorldRoot.dict["score"]
	set_text(new_score)
