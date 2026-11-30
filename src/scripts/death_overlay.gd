extends ColorRect

var is_player_dead: bool = false
var switch_duration: float = 2
var player_died_text: TextureRect
@export var death_text_shader: Shader
var material_instance: ShaderMaterial

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.color.a = 0.0
	SignalBus.connect_signal("player_died", player_died_handler)

func _process(delta: float) -> void:
	if is_player_dead && self.color.a < 1.0:
		self.color.a += delta
		
func player_died_handler(data: Array):
	visible = true
	is_player_dead = true
	#jesli otrzyma true, to oznacza ze nas wsyslo, else ze wylecielismy
	#print(data[0])
	player_died_text = $YouGotSucked if (data[0]) else $YouWentTooFar
	print(player_died_text)
	player_died_text.visible = true
	material_instance = ShaderMaterial.new()
	material_instance.shader = death_text_shader
	player_died_text.material = material_instance
	var t = create_tween()
	if data[0]: t.tween_interval(1) #allow camera to zoom in first
	t.tween_property(self, "self_modulate", Color(0,0,0,1), switch_duration / 3) 
	t.tween_method(set_delta_of_shader, 0.0, 1.0, switch_duration / 4)

func set_delta_of_shader(delta: float):
	material_instance.set_shader_parameter("percentage", delta)
	
