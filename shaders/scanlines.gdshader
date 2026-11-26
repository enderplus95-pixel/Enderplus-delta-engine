shader_type canvas_item;

// A subtle full-screen scanline overlay for a retro-inspired look.
uniform float strength : hint_range(0.0, 0.25) = 0.08;
uniform float line_density : hint_range(40.0, 720.0) = 360.0;

void fragment() {
	float scanline = sin(UV.y * line_density * 6.2831853) * 0.5 + 0.5;
	float shade = 1.0 - strength * (1.0 - scanline);
	COLOR = vec4(vec3(shade), 1.0);
}
