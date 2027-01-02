shader_type spatial;
render_mode unshaded;

uniform sampler2D mask : source_color, repeat_enable, filter_nearest;
uniform vec3 glow_color : source_color; // The color that will glow
uniform vec3 glow_emission : source_color; // Color of the emission
uniform float glow_strength = 1.0; // Emission strength multiplier
uniform float tolerance = 0.25;

// Scroll direction and speed
uniform vec2 scroll_direction = vec2(0.0, 1.0); // Default to upward scroll
uniform float scroll_speed = 1.0; // Speed of scrolling
uniform float displacement_height = 0.2;

void vertex() {
    vec2 scrolled_uv = UV + scroll_direction * scroll_speed * TIME;

    float noise_value = textureLod(mask, scrolled_uv, 0.0).r;
    float glow_mask = step(tolerance, noise_value);

    VERTEX += NORMAL * glow_mask * displacement_height;
}

void fragment() {
    vec2 scrolled_uv = UV + scroll_direction * scroll_speed * TIME;
    vec4 albedo = texture(mask, scrolled_uv);

    float color_match = 1.0 - step(tolerance, distance(albedo.rgb, glow_color));

    ALBEDO = albedo.rgb + glow_emission * glow_strength;
    ALPHA = color_match;
    ALPHA_SCISSOR_THRESHOLD = 0.5;
}
