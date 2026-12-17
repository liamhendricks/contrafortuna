shader_type spatial;
render_mode cull_back, blend_add;

uniform vec4 color : source_color = vec4(0.0,0.0,0.0,0.0);
uniform sampler2D tex;

void fragment() {
	vec4 t = texture(tex, UV + TIME / 4.0);
	ALBEDO = mix(color.rgb, t.rgb, 0.2);
}
