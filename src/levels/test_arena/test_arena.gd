extends Node2D

const MAIN_MENU_PATH: NodePath = "res://src/ui/main_menu/MainMenu.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_retry_pressed() -> void:
	SfxSystem.play_sfx(preload("res://assets/sounds/SFX/sound_main_menu5.mp3"))
	SignalBus.clear_all_signals()
	get_tree().reload_current_scene()

func _on_quit_pressed() -> void:
	set_process(false)
	SceneLoader.load_scene(MAIN_MENU_PATH)
