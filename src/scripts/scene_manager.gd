extends Node

const MAIN_MENU_PATH: NodePath = "res://src/ui/main_menu/MainMenu.tscn"
const BEGINNING_CUTSCENE_PATH = "" # nalezy to wypelnic
const LEVEL_PATHS_IN_ORDER: Array[NodePath] = [
	"res://src/levels/test_arena/test_arena.tscn",
	"res://src/levels/level1/level_1.tscn",
	"res://src/levels/level2/level_2.tscn",
	"res://src/levels/level3/level_3.tscn",
	"res://src/levels/level4/level_4.tscn"
]
const FINAL_CUTSCENE_PATH = "res://src/cutscenes/EndingCutscene.tscn" # nalezy to wypelnic

var current_scene_index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	SceneLoader.load_scene(MAIN_MENU_PATH)

func load_beginning_cutscene() -> void:
	SceneLoader.load_scene(BEGINNING_CUTSCENE_PATH)

func load_first_level() -> void:
	SceneLoader.load_scene(LEVEL_PATHS_IN_ORDER[0])

func reload_level() -> void:
	SceneLoader.load_scene(LEVEL_PATHS_IN_ORDER[current_scene_index])

func next_scene() -> void:
	current_scene_index += 1
	if current_scene_index >= len(LEVEL_PATHS_IN_ORDER):
		SceneLoader.load_scene(MAIN_MENU_PATH)
		return
		
	
	match current_scene_index:
		1:
			SoundtrackSystem.play_tracks(["mainLoop", "additionalLoop","synthLoop","meLoop"])
			

		2:
			SoundtrackSystem.play_tracks(["mainLoop", "additionalLoop","meLoop","pianoLoop","creepyLoop"])
			

		3:
			SoundtrackSystem.play_tracks(["mainLoop","reaperLoop","dubstepLoop","pianoLoop","meLoop","shiftyLoop"])
		

		_:
			SoundtrackSystem.play_tracks(["mainLoop"])

	SceneLoader.load_scene(LEVEL_PATHS_IN_ORDER[current_scene_index])
