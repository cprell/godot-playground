shader_type canvas_item;
// Bayit Smart Studio - Pixel FX Lite - CRT Screen (lite)
// Scanlines, vignette and a brightness lift. Put it on a TextureRect / Sprite2D showing your game.
// The full pack adds curved glass, phosphor mask, colour fringing, flicker and rolling bar.

uniform float scanline_strength : hint_range(0.0, 1.0) = 0.35;
uniform float scanline_count = 180.0;
uniform float vignette : hint_range(0.0, 1.0) = 0.35;
uniform float brightness : hint_range(0.5, 2.0) = 1.15;

varying vec4 v_mod;
void vertex() { v_mod = COLOR; }

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float line = 0.5 + 0.5 * cos(UV.y * scanline_count * 6.28318);
	vec3 col = tex.rgb * (1.0 - scanline_strength * line);
	col *= 1.0 - vignette * smoothstep(0.35, 0.75, length(UV - 0.5));
	COLOR = vec4(col * brightness, tex.a) * v_mod;
}