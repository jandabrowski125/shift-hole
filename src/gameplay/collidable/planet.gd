extends RigidBody2D

@export var sprite_texture: Texture
@export var planet_num: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = sprite_texture
	
func get_planet_num() -> int:
	return planet_num
