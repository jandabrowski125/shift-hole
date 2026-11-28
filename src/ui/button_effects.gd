extends TextureButton

var curr_delta: float = 0
var curr_tween: Tween = null

func _on_mouse_entered() -> void:
	if curr_tween != null: curr_tween.stop()
	var t = create_tween()
	curr_tween = t
	t.tween_method(set_delta_of_shader, curr_delta, 1.0, 1.0 / 4)

func set_delta_of_shader(delta: float):
	curr_delta = delta
	material.set_shader_parameter("percentage", delta)

func _on_mouse_exited() -> void:
	if curr_tween != null: curr_tween.stop()
	var t = create_tween()
	curr_tween = t
	t.tween_method(set_delta_of_shader, curr_delta, 0.0, 1.0 / 4)
