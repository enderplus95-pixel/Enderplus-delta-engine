shader_type canvas_item;

// Posterize sampled colors into a small number of levels.
uniform float color_steps : hint_range(2.0, 16.0) = 5.0;
uniform float effect_mix : hint_range(0.0, 1.0) = 0.35;

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	vec3 quantized = floor(source.rgb * color_steps) / color_steps;
	COLOR = vec4(mix(source.rgb, quantized, effect_mix), source.a);
}
