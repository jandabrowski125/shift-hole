extends Area2D

@export_file("*.tscn") var next_level: String
@export var next_background: Texture2D
@export var diameter: float = 128.0

@export_group("Suck In Animation")
@export var duration: float = 1.2
@export var turns: float = 2.0

var is_completing := false

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	if next_background:
		$Sprite2D.texture = next_background
		var short_side := minf(next_background.get_width(), next_background.get_height())
		$Sprite2D.scale = Vector2.ONE * (diameter / short_side)

func _on_area_entered(area: Area2D) -> void:
	# Ignore GravityArea2D and any other areas
	if is_completing or area.name != "CollisionTrigger":
		return

	# Walk up from the trigger to find the player
	var node: Node = area
	while node and not node.is_in_group("player"):
		node = node.get_parent()

	if node == null:
		print("No parent of CollisionTrigger is in the player group")
		return

	is_completing = true
	suck_in.call_deferred(node)
	
	
func suck_in(player: Node2D) -> void:
	# Stop the player from moving on its own
	SignalBus.emit("player_succeeded", [2, global_position])
	player.set_physics_process(false)
	player.set_process(false)
	player.set_process_input(false)
	player.set_process_unhandled_input(false)
	if player is RigidBody2D:
		player.freeze = true

	var offset := player.global_position - global_position
	var start_radius := offset.length()
	var start_angle := offset.angle()
	SfxSystem.play_sfx(preload("res://assets/sounds/SFX/wygrywanko.wav"))

	# Moves the player along a shrinking spiral (t goes from 0 to 1)
	var spiral := func(t: float) -> void:
		var angle := start_angle + turns * TAU * t
		var radius := start_radius * (1.0 - t)
		player.global_position = global_position + Vector2.from_angle(angle) * radius

	var tween := create_tween().set_parallel()
	tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_method(spiral, 0.0, 1.0, duration)
	tween.tween_property(player, "rotation", player.rotation + TAU * turns, duration)
	tween.tween_property(player, "scale", Vector2.ONE * 0.01, duration)
	tween.tween_property(player, "modulate:a", 0.0, duration)
	await tween.finished
	
	
	
	SceneManager.next_scene()
	#complete_level()

#func complete_level() -> void:
	#if next_level.is_empty():
		#print("No next level set")
		#return
	#get_tree().change_scene_to_file(next_level)
