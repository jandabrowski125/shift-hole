extends Area2D

@export_file("*.tscn") var next_level: String
@export var next_background: Texture2D
@export var diameter: float = 128.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if next_background:
		$Sprite2D.texture = next_background
		var short_side := minf(next_background.get_width(), next_background.get_height())
		$Sprite2D.scale = Vector2.ONE * (diameter / short_side)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		complete_level.call_deferred()

func complete_level() -> void:
	if next_level.is_empty():
		print("No next level set")
		return
	get_tree().change_scene_to_file(next_level)
