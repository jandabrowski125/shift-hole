shader_type canvas_item;

uniform float treshold = 1.0;

void fragment() {
	if (UV.x < (treshold)) {
		COLOR.a = 0.0;
;	}
	else {
		COLOR.a = (UV.x - treshold * 1.5) * (0.3/treshold);
	}
}