shader_type canvas_item;

uniform float flash_amount : hint_range(0.0, 1.0);

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    vec4 white = vec4(1.0);
    COLOR = mix(tex, white, flash_amount) * tex.a;
}
