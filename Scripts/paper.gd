extends Area2D


const CUT_COOLDOWN: float = 0.50
const DISTANCE_MIN: float = 0.25
const DRIFT_CHANGE: float = 1.15
const BURST_RADIUS: float = 10000.0

@onready var sprite_m = $MainSprite
@onready var sprite_1 = $CutSprite1
@onready var sprite_2 = $CutSprite2
@onready var collider = $CollisionShape2D

@export var direction: Vector2 = Vector2.ZERO
@export var speed: float = 0
@export var rotating: float = 0

var point_popup_scene = preload("res://Prefabs/PointPopup.tscn")
var cut_status = 0


func _ready() -> void:
	direction = direction.normalized()
	GlobalState.bubble_burst.connect(bubble)
	if cut_status == 0:
		sprite_m.show()
		sprite_1.hide()
		sprite_2.hide()
	if cut_status == 1:
		collider.set_deferred("disabled", true)
		sprite_m.hide()
		sprite_1.show()
		sprite_2.hide()
	if cut_status == 2:
		collider.set_deferred("disabled", true)
		sprite_m.hide()
		sprite_1.hide()
		sprite_2.show()


func _physics_process(delta: float) -> void:
	
	if cut_status == 3:
		self.modulate.a -= delta
		return
	
	if cut_status: self.modulate = self.modulate.lerp(Color.YELLOW, 0.05)
	if global_position.distance_to(Vector2.ZERO) > 1200.0: queue_free()
	global_position += direction * speed * delta
	global_rotation += rotating * delta


func bubble(bubble_pos: Vector2):
	if global_position.distance_to(bubble_pos) < BURST_RADIUS:
		if cut_status == 0:
			point_popup(0)
			cut_status = 3


func shader_translate(pos: Vector2) -> Vector2:
	var pivot = global_position
	var rotated = (pos - pivot).rotated(-global_rotation) + pivot
	var center = collider.global_position
	var offset = collider.shape.size / 2.0
	var reflected_offset = Vector2(offset.x, -offset.y)
	var top_left = center - reflected_offset
	var total_offset = reflected_offset * 2
	var translated = (rotated - top_left) / 2
	var shader_x = translated.x / total_offset.x
	var shader_y = translated.y / total_offset.y
	var final = Vector2(shader_x, 1 - shader_y)
	return final


func point_popup(points: int):
	var popup_instance: Label = point_popup_scene.instantiate()
	popup_instance.text = "+" + str(points)
	popup_instance.global_position = global_position
	get_tree().root.add_child(popup_instance)


func set_cut_details(
	sprite: Sprite2D,
	shader_pos_enter: Vector2,
	slope: float,
):
	sprite.material.set_shader_parameter("cut_start_x", shader_pos_enter.x)
	sprite.material.set_shader_parameter("cut_start_y", shader_pos_enter.y)
	sprite.material.set_shader_parameter("slope", slope)


func cut(details: PaperEntry):
	
	if cut_status > 0: return
	
	var translated_place_enter = (details.place_enter 
		+ (global_position - details.pos_enter))
	var translated_place_exit = (details.place_exit 
		+ (global_position - details.pos_exit))
	
	var shader_pos_enter = shader_translate(translated_place_enter)
	var shader_pos_exit  = shader_translate(translated_place_exit)
	
	var slope_term_x = (shader_pos_exit.x - shader_pos_enter.x)
	var slope_term_y = (shader_pos_exit.y - shader_pos_enter.y)
	var slope = slope_term_y / slope_term_x
	
	set_cut_details(sprite_1, shader_pos_enter, slope)
	set_cut_details(sprite_2, shader_pos_enter, slope)
	
	var above_points: int = 0
	
	for point in GlobalState.CUT_POINTS:
		var rhs = slope * (point.x - shader_pos_enter.x) + shader_pos_enter.y
		if point.y > rhs: above_points += 1
	
	var points: int = 13 - abs(13 - above_points)
	GlobalState.paper_cut += points
	point_popup(points)
	
	var paper1: Area2D = duplicate()
	var paper2: Area2D = duplicate()
	
	paper1.cut_status = 1
	paper2.cut_status = 2
	
	paper1.direction = direction
	paper2.direction = direction
	
	var rand_dir = Vector2(randf(), randf())
	
	paper1.direction += rand_dir.normalized().rotated(PI)
	paper2.direction -= rand_dir.normalized().rotated(PI)
	
	paper1.speed = speed * DRIFT_CHANGE
	paper2.speed = speed * DRIFT_CHANGE
	
	get_parent().add_child(paper1)
	get_parent().add_child(paper2)
	
	queue_free()
