extends Node2D


const SPAWN_COOLDOWN_MIN = 1.0
const SPAWN_COOLDOWN_MAX = 2.0

const SPAWN_ROTATE_MIN_DEG = -30.0
const SPAWN_ROTATE_MAX_DEG = +30.0

const SPAWN_ROTATE_SPEED_MIN = -3.0
const SPAWN_ROTATE_SPEED_MAX = +3.0

const SPAWN_SPEED_MIN = 600.0
const SPAWN_SPEED_MAX = 1200.0

const VERTICAL_OFFSET = 600
const HORIZONTAL_OFFSET = 1000

const TIMER_INCREASE_AMT = 0.1
const BUBBLE_SPAWN_CHANCE = 0.1

@onready var paper_scene = preload("res://Prefabs/Paper.tscn")
@onready var bubble_scene = preload("res://Prefabs/Bubble.tscn")

var timer: float = 0.0
var curr_spawn_cooldown: float = 0.0


func spawn_new_paper():
	
	var new_paper: Area2D
	if randf() > BUBBLE_SPAWN_CHANCE:
		new_paper = paper_scene.instantiate()
	else:
		new_paper = bubble_scene.instantiate()
	
	var side = randi() % 4
	
	match side:
		0: # Left
			new_paper.global_position = Vector2(
				-HORIZONTAL_OFFSET,
				randf_range(-VERTICAL_OFFSET, VERTICAL_OFFSET))
		1: # Right
			new_paper.global_position = Vector2(
				+HORIZONTAL_OFFSET,
				randf_range(-VERTICAL_OFFSET, VERTICAL_OFFSET))
		2: # Top
			new_paper.global_position = Vector2(
				randf_range(-HORIZONTAL_OFFSET, HORIZONTAL_OFFSET),
				+VERTICAL_OFFSET)
		3: # Bottom
			new_paper.global_position = Vector2(
				randf_range(-HORIZONTAL_OFFSET, HORIZONTAL_OFFSET),
				-VERTICAL_OFFSET)
	
	new_paper.rotating = randf_range(
		SPAWN_ROTATE_SPEED_MIN, SPAWN_ROTATE_SPEED_MAX)
	new_paper.direction = Vector2.ZERO - new_paper.global_position
	new_paper.direction = new_paper.direction.rotated(randf_range(
		deg_to_rad(SPAWN_ROTATE_MIN_DEG), deg_to_rad(SPAWN_ROTATE_MAX_DEG)))
	new_paper.speed = randf_range(SPAWN_SPEED_MIN, SPAWN_SPEED_MAX)
	
	add_child(new_paper)


func _process(delta: float) -> void:
	timer += delta
	if timer > curr_spawn_cooldown:
		timer = 0.0
		curr_spawn_cooldown = randf_range(
			SPAWN_COOLDOWN_MIN, SPAWN_COOLDOWN_MAX) / max(
				TIMER_INCREASE_AMT * GlobalState.global_timer, 1)
		spawn_new_paper()
