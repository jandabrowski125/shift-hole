extends Node
var dangerLoop: AudioStreamPlayer
@export var volume_curve: Curve

func _ready():
	dangerLoop = $DangerZoneLoopPlayer
	dangerLoop.volume_db = -80
	dangerLoop.play()

func set_danger_volume(trauma: float):
	#if trauma <= 0.1:
		#return
	#var input_value = clampf(trauma, 0.0, 1.0)
	#var curved_volume = volume_curve.sample(input_value)
	dangerLoop.volume_linear = trauma 

func play_sfx(sound: AudioStream):
	var player = AudioStreamPlayer.new()
	add_child(player)
	
	player.bus = "SfX"
	player.stream = sound
	player.finished.connect(player.queue_free)
	player.play()
	
