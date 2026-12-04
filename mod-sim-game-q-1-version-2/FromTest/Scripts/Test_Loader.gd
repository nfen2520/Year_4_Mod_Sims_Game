extends Control


@export var initial_scene: WorldInfo
@export var play_button: Button
@export_enum("hi", "hello", "by") var greet = "hi"

func _ready():
	play_button.pressed.connect(_on_button_pressed)
	
func _on_button_pressed() -> void:
	SceneLoader.load_scene(initial_scene)
	print(greet)
