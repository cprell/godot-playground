shader_type canvas_item;

uniform float speed = 2.0;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float mini_pulse = 0.1 * sin(TIME * speed);
	vec3 yellow = vec3(1.0, 1.0, 0.0);
	COLOR = vec4(mix(tex.rgb, yellow, mini_pulse), tex.a);
}