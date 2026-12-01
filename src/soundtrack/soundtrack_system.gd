extends Node

@export var normal_volume_db := -10.0
@export var muted_volume_db := -80.0
@export var transition_time := 1.0

@onready var mainLoop: AudioStreamPlayer = $MainLoopPlayer
@onready var additionalLoop: AudioStreamPlayer = $AdditionalLoopPlayer
@onready var synthLoop: AudioStreamPlayer = $SynthLoopPlayer
@onready var meLoop: AudioStreamPlayer = $MassEffectLoopPlayer
@onready var creepyLoop: AudioStreamPlayer = $CreepyLoopPlayer
@onready var dubstepLoop: AudioStreamPlayer = $DubstepLoopPlayer
@onready var reaperLoop: AudioStreamPlayer = $ReaperLoopPlayer
@onready var pianoLoop: AudioStreamPlayer = $PianoLoopPlayer
@onready var shiftyLoop: AudioStreamPlayer = $ItsTimeLoopPlayer


var loops

func _ready() -> void:
	loops = {
		"mainLoop": mainLoop, 
		"additionalLoop": additionalLoop,
		"synthLoop": synthLoop,
		"meLoop": meLoop,
		"creepyLoop": creepyLoop,
		"dubstepLoop": dubstepLoop,
		"reaperLoop": reaperLoop,
		"pianoLoop": pianoLoop,
		"shiftyLoop": shiftyLoop
	}
	
	for loop in loops:
		loops[loop].volume_db = muted_volume_db
	
	for loop in loops:
		loops[loop].play()
	
	play_tracks(["mainLoop"])


func play_tracks(tracks: Array) -> void:
	var tween := create_tween()

	var volume_to_set = 0
	for loop in loops:
		if loop not in tracks:
			volume_to_set = muted_volume_db
		else:
			volume_to_set = normal_volume_db

		tween.parallel().tween_property(
			loops[loop],
			"volume_db",
			volume_to_set,
			transition_time
		)

	await tween.finished
