shader_type spatial;

uniform float power = 1.0;
uniform float bulge = 0.03;
uniform vec3 tint = vec3(0.75, 0.95, 0.85);

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void vertex() {
	vec2 c = UV - vec2(0.5);
	float r2 = dot(c, c) * 4.0;
	VERTEX.z += bulge * (1.0 - clamp(r2, 0.0, 1.0));
}

void fragment() {
	vec2 q = abs(UV - vec2(0.5)) - vec2(0.45);
	if (length(max(q, 0.0)) > 0.05) { discard; }
	vec2 c = UV - vec2(0.5);
	float vig = 1.0 - smoothstep(0.25, 0.7, length(c));
	float n = hash(floor(UV * 140.0) + floor(TIME * 24.0));
	float scan = 0.85 + 0.15 * sin(UV.y * 300.0 + TIME * 6.0);
	float flicker = 0.9 + 0.1 * hash(vec2(floor(TIME * 12.0), 1.0));
	vec3 col = vec3(n) * tint * scan * vig * flicker * 0.6;
	ALBEDO = col * power;
	EMISSION = col * power;
}