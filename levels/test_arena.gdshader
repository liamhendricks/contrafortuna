shader_type spatial;
render_mode unshaded, blend_add;

uniform sampler2D mask : source_color, repeat_enable, filter_nearest;
uniform vec2 scroll_direction = vec2(0.0, 1.0); // Default to upward scroll
uniform float scroll_speed = 1.0; // Speed of scrolling
uniform float displacement_height = 0.2;

void vertex() {
    vec2 scrolled_uv = UV + scroll_direction * scroll_speed * TIME;

    float noise_value = textureLod(mask, scrolled_uv, 0.0).r;
    float glow_mask = step(0.1, noise_value);

    VERTEX += NORMAL * glow_mask * displacement_height;
}

void fragment() {
	// Called for every pixel the material is visible on.
}