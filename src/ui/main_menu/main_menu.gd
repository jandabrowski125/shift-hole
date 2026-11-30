extends Control

@export var initial_scene: StringName = &""
@onready var new_game_button: TextureButton = $VBoxContainer/StartButton
@onready var how_to_play_button: TextureButton = $VBoxContainer/HowToPlayButton
@onready var exit_button: TextureButton = $VBoxContainer/ExitButton

func _ready() -> void:
	pass


func _on_new_game_pressed() -> void:
	SceneManager.load_first_level()
	SoundtrackSystem.play_tracks(["mainLoop", "additionalLoop"])


func _on_exit_pressed() -> void:
	get_tree().quit()
