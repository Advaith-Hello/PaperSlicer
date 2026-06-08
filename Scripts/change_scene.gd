extends Control


@export var change_to_scene: String

const INSTRUCTIONS = "res://Scenes/Instructions.tscn"


func _on_button_pressed() -> void:
	if GlobalState.first_time:
		if get_tree().current_scene.name == "LevelMenu":
			if change_to_scene == "res://Scenes/GameScene.tscn":
				get_tree().change_scene_to_file(INSTRUCTIONS)
				return
	
	get_tree().change_scene_to_file(change_to_scene)
