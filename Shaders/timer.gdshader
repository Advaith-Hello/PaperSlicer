shader_type canvas_item;


uniform float amount : hint_range(0.0, 1.0);
uniform vec4 color;


void fragment() {
	if (UV.x > amount) {discard;}
	COLOR = color;
}
