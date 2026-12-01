extends RigidBody2D

@export var sprite_texture: Texture
@export var planet_num: int

var is_swallowed: bool = false
var swallowed_by: Node2D = null
var material_instance: ShaderMaterial
@export var shader: Shader
var body_in_proximity: Node2D

func _ready():
	$Sprite2D.texture = sprite_texture
	material_instance = ShaderMaterial.new()
	material_instance.shader = shader
	$Sprite2D.material = material_instance
	
func get_planet_num() -> int:
	return planet_num
	
func become_swallowed(into: Node2D):
	swallowed_by = into
	is_swallowed = true
	
func _process(delta: float):
	if is_swallowed:
		if swallowed_by == null:
			return
		var distance_to_player: float = global_position.distance_to(swallowed_by.global_position)
		var proximity_factor = calculate_proximity_factor(distance_to_player)
		material_instance.set_shader_parameter(
			"proximity_factor",
			proximity_factor
		)
		material_instance.set_shader_parameter(
			"stretch_direction", 
			global_position.direction_to(swallowed_by.global_position)
		)
		gravity_scale += proximity_factor
		if distance_to_player < 20: free()
		
func calculate_proximity_factor(
	distance: float, 
	maximum: float = 0.6
):
	return min(maximum * (1 - distance/100), maximum)
