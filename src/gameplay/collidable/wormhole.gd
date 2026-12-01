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
	body_entered.connect(_on_body_entered)
	if next_background:
		$Sprite2D.texture = next_background
		var short_side := minf(next_background.get_width(), next_background.get_height())
		$Sprite2D.scale = Vector2.ONE * (diameter / short_side)

func _on_area_entered(area: Area2D) -> void:
	# A planet whose root is an Area2D
	if area.is_in_group("planet"):
		_swallow_planet(area)
		return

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
	finish_level.call_deferred(node)

func _on_body_entered(body: Node2D) -> void:
	# A planet whose root is a physics body
	if body.is_in_group("planet"):
		_swallow_planet(body)

func _swallow_planet(planet: Node2D) -> void:
	if planet.has_meta("sucked_in"):
		return
	planet.set_meta("sucked_in", true)
	remove_planet.call_deferred(planet)

func finish_level(player: Node2D) -> void:
	SignalBus.emit("player_succeeded", [2, global_position])
	await suck_in(player).finished
	SceneManager.next_scene()

func remove_planet(planet: Node2D) -> void:
	await suck_in(planet).finished
	planet.queue_free()

# Shared animation for the player and planets
func suck_in(object: Node2D) -> Tween:
	# Stop the object from moving on its own
	object.set_physics_process(false)
	object.set_process(false)
	object.set_process_input(false)
	object.set_process_unhandled_input(false)
	if object is RigidBody2D:
		object.freeze = true

	var offset := object.global_position - global_position
	var start_radius := offset.length()
	var start_angle := offset.angle()
	SfxSystem.play_sfx(preload("res://assets/sounds/SFX/wygrywanko.wav"))

	# Moves the object along a shrinking spiral (t goes from 0 to 1)
	var spiral := func(t: float) -> void:
		var angle := start_angle + turns * TAU * t
		var radius := start_radius * (1.0 - t)
		object.global_position = global_position + Vector2.from_angle(angle) * radius

	var tween := create_tween().set_parallel()
	tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_method(spiral, 0.0, 1.0, duration)
	tween.tween_property(object, "modulate:a", 0.0, duration)

	# Physics can override a RigidBody2D's scale, so shrink its children instead
	var targets: Array = object.get_children() if object is RigidBody2D else [object]
	for target in targets:
		if target is Node2D:
			tween.tween_property(target, "rotation", target.rotation + TAU * turns, duration)
			tween.tween_property(target, "scale", Vector2.ONE * 0.01, duration)

	return tween
