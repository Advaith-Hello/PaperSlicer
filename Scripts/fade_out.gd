extends Label


const FADE_OUT_SPEED = 1.0


func _process(delta: float) -> void:
	var value = float(text.substr(1)) / 13
	self.modulate = Color.from_hsv(value * 0.35, 1.0, 1.0, modulate.a)
	modulate.a -= FADE_OUT_SPEED * delta
