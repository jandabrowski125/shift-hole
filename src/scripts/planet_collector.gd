extends HBoxContainer

var collected_planets: Array[TextureRect] = []
var collect_queue: Array[int] = []
var is_animating: bool = false
var active_tween: Tween = null


func _ready() -> void:
	visible = false
	modulate.a = 0.0
	position = Vector2(498, -200)

	for child in get_children():
		if child is TextureRect:
			collected_planets.append(child)
			if child.material is ShaderMaterial:
				(child.material as ShaderMaterial).set_shader_parameter("is_grey", true)

	SignalBus.connect_signal("planet_collected", planet_collected_handler)


func planet_collected_handler(data: Variant) -> void:
	var index := data as int
	if index < 0 or index >= collected_planets.size():
		return

	collect_queue.append(index)
	if not is_animating:
		_process_next_planet()


func _process_next_planet() -> void:
	if collect_queue.is_empty():
		_hide_container()
		return

	is_animating = true
	var index: int = collect_queue.pop_front()
	var planet := collected_planets[index]
	var planet_scale := planet.scale
	var label := planet.get_node_or_null("Label") as Label

	if active_tween and active_tween.is_valid():
		active_tween.kill()

	active_tween = create_tween()
	visible = true

	# Slide down only if currently hidden/above screen
	if modulate.a < 0.99 or position.y < 0.0:
		active_tween.tween_property(self, "position", Vector2(498, 1), 1.0).set_trans(Tween.TRANS_BOUNCE)
		active_tween.parallel().tween_property(self, "modulate:a", 1.0, 1.0).set_ease(Tween.EASE_OUT)

	# Animate the newly collected planet
	active_tween.tween_property(planet, "scale", planet_scale * 1.3, 0.5).set_trans(Tween.TRANS_SINE)
	active_tween.tween_callback(func() -> void:
		if planet.material is ShaderMaterial:
			(planet.material as ShaderMaterial).set_shader_parameter("is_grey", false)
	)
	active_tween.tween_property(planet, "scale", planet_scale, 0.5)

	if label:
		active_tween.tween_property(label, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_OUT)
		active_tween.parallel().tween_property(label, "scale", Vector2(35, 35), 1.0).set_ease(Tween.EASE_OUT)

	# When this planet finishes, check if more are waiting in the queue
	active_tween.finished.connect(func() -> void:
		_process_next_planet()
	)


func _hide_container() -> void:
	if active_tween and active_tween.is_valid():
		active_tween.kill()

	active_tween = create_tween()
	active_tween.tween_property(self, "position", Vector2(498, -200), 1.0)
	active_tween.parallel().tween_property(self, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_IN)
	active_tween.finished.connect(func() -> void:
		# Only hide if nothing was queued while hiding
		if collect_queue.is_empty():
			visible = false
			is_animating = false
	)
