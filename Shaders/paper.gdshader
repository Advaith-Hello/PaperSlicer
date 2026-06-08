shader_type canvas_item;


uniform bool paper_num;
uniform float slope;
uniform float cut_start_x : hint_range(0.0, 1.0);
uniform float cut_start_y : hint_range(0.0, 1.0);


void fragment() {
	float eval = slope * (UV.x - cut_start_x) + cut_start_y;
	if ((eval > UV.y && paper_num) || (eval < UV.y && !paper_num)) {discard;}
}
