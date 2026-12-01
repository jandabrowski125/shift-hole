shader_type canvas_item;

uniform bool is_grey = false;

void fragment() {
	if (is_grey) {
		vec4 color = texture(TEXTURE, UV);
		float shade = length(color.rgb)/2.0;
		COLOR = vec4(shade,shade,shade,color.a);
	}
}
