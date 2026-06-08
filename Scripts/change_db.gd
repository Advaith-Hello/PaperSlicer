extends HSlider


@export var bus_to_change: String

@onready var bus_index = AudioServer.get_bus_index(bus_to_change)


func _ready() -> void:
	value = db_to_linear(AudioServer.get_bus_volume_db(bus_index))


func _on_value_changed(linear_value: float) -> void:
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(linear_value))
	if linear_value == 0: AudioServer.set_bus_mute(bus_index, true)
	else: AudioServer.set_bus_mute(bus_index, false)
