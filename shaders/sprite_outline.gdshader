shader_type canvas_item;

// Draw an outline around the opaque part of a sprite texture.
uniform vec4 outline_color : source_color = vec4(0.1, 0.95, 0.8, 1.0);
uniform float outline_width : hint_range(0.0, 4.0) = 1.0;

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	float neighbor_alpha = 0.0;
	vec2 offset = TEXTURE_PIXEL_SIZE * outline_width;
	neighbor_alpha = max(neighbor_alpha, texture(TEXTURE, UV + vec2(offset.x, 0.0)).a);
	neighbor_alpha = max(neighbor_alpha, texture(TEXTURE, UV - vec2(offset.x, 0.0)).a);
	neighbor_alpha = max(neighbor_alpha, texture(TEXTURE, UV + vec2(0.0, offset.y)).a);
	neighbor_alpha = max(neighbor_alpha, texture(TEXTURE, UV - vec2(0.0, offset.y)).a);
	if (source.a > 0.01) {
		COLOR = source;
	} else if (neighbor_alpha > 0.01) {
		COLOR = outline_color;
	} else {
		COLOR = vec4(0.0);
	}
}
