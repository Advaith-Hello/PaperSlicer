extends Area2D


@export var direction: Vector2 = Vector2.ZERO
@export var speed: float = 0
@export var rotating: float = 0

var point_popup_scene = preload("res://Prefabs/PointPopup.tscn")


func _ready() -> void:
	direction = direction.normalized()
	$AnimatedSprite2D.animation = "Alive"


func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	global_rotation += rotating * delta


func cut(_details: PaperEntry):
	GlobalState.bubble_burst.emit(global_position)
	point_popup(0)
	call_deferred("queue_free")


func point_popup(points: int):
	var popup_instance: Label = point_popup_scene.instantiate()
	popup_instance.text = "+" + str(points)
	popup_instance.global_position = global_position
	get_tree().root.add_child(popup_instance)
