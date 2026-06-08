extends Node


# Signals
@warning_ignore("unused_signal")
signal bubble_burst(bubble_pos: Vector2)

# Variables
var paper_cut: int = 0
var global_timer: float = 0.0
var first_time = true

# Constants
const CUT_POINTS: Array[Vector2] = [
	
	Vector2(0.00, 0.00),
	Vector2(0.00, 0.25),
	Vector2(0.00, 0.50),
	Vector2(0.00, 0.75),
	Vector2(0.00, 1.00),
	
	Vector2(0.25, 0.00),
	Vector2(0.25, 0.25),
	Vector2(0.25, 0.50),
	Vector2(0.25, 0.75),
	Vector2(0.25, 1.00),
	
	Vector2(0.50, 0.00),
	Vector2(0.50, 0.25),
	Vector2(0.50, 0.50),
	Vector2(0.50, 0.75),
	Vector2(0.50, 1.00),
	
	Vector2(0.75, 0.00),
	Vector2(0.75, 0.25),
	Vector2(0.75, 0.50),
	Vector2(0.75, 0.75),
	Vector2(0.75, 1.00),
	
	Vector2(1.00, 0.00),
	Vector2(1.00, 0.25),
	Vector2(1.00, 0.50),
	Vector2(1.00, 0.75),
	Vector2(1.00, 1.00),
]
