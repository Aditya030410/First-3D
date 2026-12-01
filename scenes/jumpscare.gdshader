shader_type canvas_item;

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	if (min(c.r, min(c.g, c.b)) > 0.98) {
		discard;
	}
	if (UV.x < 0.25 && UV.y < 0.25) {
		discard;
	}
	COLOR = c;
}