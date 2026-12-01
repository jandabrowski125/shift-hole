extends Control

@export var initial_scene: StringName = &""
@onready var new_game_button: TextureButton = $VBoxContainer/StartButton
@onready var how_to_play_button: TextureButton = $VBoxContainer/HowToPlayButton
@onready var exit_button: TextureButton = $VBoxContainer/ExitButton
@export var click_sound_1: AudioStream
@export var click_sound_2: AudioStream

func _ready() -> void:
	pass


func _on_new_game_pressed() -> void:
	SceneManager.load_first_level()
	SoundtrackSystem.play_tracks(["mainLoop", "additionalLoop"])
	SfxSystem.play_sfx(click_sound_1)


func _on_exit_pressed() -> void:
	SfxSystem.play_sfx(click_sound_2)
	get_tree().quit()


func _on_how_to_play_button_pressed() -> void:
	SfxSystem.play_sfx(click_sound_2)
