extends Node2D


@onready var active_sprite:  Sprite2D = $Active
@onready var passive_sprite: Sprite2D = $Passive
@onready var paper_cut_sfx:  AudioStreamPlayer = $PaperCutSFX
@onready var bubble_pop_sfx: AudioStreamPlayer = $BubblePopSFX

var papers_in: Dictionary[Node2D, PaperEntry]
var offset_to_mouse: Vector2
var shape := RectangleShape2D.new()
var query := PhysicsShapeQueryParameters2D.new()


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	GlobalState.first_time = false
	GlobalState.paper_cut = 0
	GlobalState.global_timer = 0.0


func _process(delta: float) -> void:
	GlobalState.global_timer += delta
	if GlobalState.global_timer > 60.00:
		get_tree().change_scene_to_file("res://Scenes/GameOver.tscn")


func _physics_process(_delta: float) -> void:
	
	offset_to_mouse = get_global_mouse_position() - global_position
	
	if Input.is_action_pressed("cut"):
		active_sprite.show()
		passive_sprite.hide()
		move_swiper()
	else:
		active_sprite.hide()
		passive_sprite.show()
		global_position = get_global_mouse_position()


func move_swiper():
	
	for body in get_areas_overlapping_manual():
		if body not in papers_in:
			if is_instance_valid(body): area_entered(body)
	
	for body in papers_in:
		if body not in get_areas_overlapping_manual():
			if is_instance_valid(body): area_exited(body)
	
	global_position += offset_to_mouse


func get_areas_overlapping_manual():
	
	var colliders = []
	var mouse_pos = get_global_mouse_position()
	shape.size = Vector2(offset_to_mouse.distance_to(Vector2.ZERO), 10)
	
	query.shape = shape
	query.collide_with_areas = true
	query.collide_with_bodies = false
	
	var half_dist = (mouse_pos - global_position) / 2.0
	var midpoint = global_position + half_dist
	
	var angle = (mouse_pos - global_position).angle()
	query.transform = Transform2D(angle, midpoint)
	
	var results = get_world_2d().direct_space_state.intersect_shape(query)
	
	for result in results:
		var collider = result["collider"]
		if is_instance_valid(collider):
			colliders.append(collider)
	
	return colliders


func is_body_valid(body: Node2D):
	return (((body.is_in_group("Paper") and 
		body.cut_status == 0) or 
		body.is_in_group("Bubble")) and 
		is_instance_valid(body))


func area_entered(body: Node2D) -> void:
	if is_body_valid(body):
		if body.is_in_group("Paper"):  paper_cut_sfx.play()
		if body.is_in_group("Bubble"): bubble_pop_sfx.play()
		papers_in[body] = PaperEntry.new()
		papers_in[body].time_enter = GlobalState.global_timer
		papers_in[body].place_enter  = global_position
		papers_in[body].pos_enter = body.global_position


func area_exited(body: Node2D) -> void:
	if is_body_valid(body):
		papers_in[body].time_exit = GlobalState.global_timer
		papers_in[body].place_exit  = global_position
		papers_in[body].pos_exit = body.global_position
		body.cut(papers_in[body])
		papers_in.erase(body)
