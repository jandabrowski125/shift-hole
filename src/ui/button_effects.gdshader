shader_type canvas_item;

uniform float percentage = 0.0;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	if (UV.x + UV.y < (percentage * 2.0)) {
		COLOR = vec4(color.r, 1.0-color.g, color.b , color.a);
	}
	else {
		COLOR = texture(TEXTURE, UV);
	}
}
