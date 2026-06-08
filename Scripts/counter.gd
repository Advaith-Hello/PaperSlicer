extends Label


enum COUNTER_MODE {
	FPS,
	POINTS,
	TIME,
}

@export var mode: COUNTER_MODE


func _process(_delta: float) -> void:
	if mode == COUNTER_MODE.FPS:
		text = "FPS: " + str(Engine.get_frames_per_second())
	if mode == COUNTER_MODE.POINTS:
		text = "Points: " + str(GlobalState.paper_cut)
	if mode == COUNTER_MODE.TIME:
		text = "%05.2f" % (60.00 - GlobalState.global_timer)
