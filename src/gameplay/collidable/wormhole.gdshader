shader_type canvas_item;

uniform float swirl = 3.0;
uniform float speed = 0.5;
uniform float edge_start : hint_range(0.0, 0.5) = 0.3;
uniform float edge_opacity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec2 size = 1.0 / TEXTURE_PIXEL_SIZE;
	float short_side = min(size.x, size.y);
	vec2 p = (UV - 0.5) * size / short_side;
	float d = length(p);

	float a = swirl * max(0.5 - d, 0.0) + TIME * speed;
	vec2 r = mat2(vec2(cos(a), sin(a)), vec2(-sin(a), cos(a))) * p;

	COLOR = texture(TEXTURE, r * short_side / size + 0.5);
	float edge = smoothstep(edge_start, 0.5, d);
	COLOR.a *= mix(1.0, edge_opacity, edge);
	COLOR.a *= 1.0 - smoothstep(0.49, 0.5, d); // keeps it circular
}