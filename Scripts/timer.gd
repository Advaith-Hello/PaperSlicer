extends ColorRect


func _process(_delta: float) -> void:
	var amount = GlobalState.global_timer / 60.0
	var hue = 0.35 - amount * 0.35
	material.set_shader_parameter("amount", 1 - amount)
	material.set_shader_parameter("color", Color.from_hsv(hue, 1.0, 1.0, 1.0))
