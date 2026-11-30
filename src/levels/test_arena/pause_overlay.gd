extends ColorRect

const MAIN_MENU_PATH: NodePath = "res://src/ui/main_menu/MainMenu.tscn"
@export var buttons_init_pos: Vector2
var is_paused: int = 0
@export var click_sound: AudioStream

func _ready() -> void:
	set_treshold(1.0)
	$Resume.position = buttons_init_pos
	$Quit.position = buttons_init_pos
	$Logo.modulate.a = 0.0
	$Logo.visible = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		is_paused = 1 - is_paused
		if is_paused:
			var t = create_tween()
			get_tree().paused = true
			visible = true
			t.tween_method(set_treshold, 1.0, 0.1, 0.1) #0.1 is a good paused treshold
			t.parallel().tween_property($Resume, "position", Vector2(73, 714), 0.2)
			t.parallel().tween_property($Quit, "position", Vector2(73, 820), 0.1)
			t.tween_property($Logo, "modulate:a", 1.0, 0.2)
		else:
			unpause()

func set_treshold(percentage: float):
	(material as ShaderMaterial).set_shader_parameter(
		"treshold",
		percentage
	)

func unpause() -> void:
	is_paused = 0
	var t = create_tween()
	t.tween_property($Logo, "modulate:a", 0.0, 0.2)
	t.parallel().tween_property($Resume, "position", buttons_init_pos, 0.1)
	t.parallel().tween_property($Quit, "position", buttons_init_pos, 0.2)
	t.tween_method(set_treshold, 0.1, 1.0, 0.05)
	t.finished.connect(func(): visible = false)
	get_tree().paused = false

func _on_resume_pressed() -> void:
	SfxSystem.play_sfx(click_sound)
	unpause()

func _on_quit_pressed() -> void:
	SfxSystem.play_sfx(click_sound)
	set_process(false)
	get_tree().paused = false
	SoundtrackSystem.play_tracks(["mainLoop"])
	SceneLoader.load_scene(MAIN_MENU_PATH)
