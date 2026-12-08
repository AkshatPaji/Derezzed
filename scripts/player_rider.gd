extends CharacterBody2D

const SPEED := 200.0

var direction := Vector2.ZERO
var queued_direction := Vector2.ZERO

func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("turn_up"):
		queued_direction = Vector2.UP
	elif event.is_action_pressed("turn_down"):
		queued_direction = Vector2.DOWN
	elif event.is_action_pressed("turn_left"):
		queued_direction = Vector2.LEFT
	elif event.is_action_pressed("turn_right"):
		queued_direction = Vector2.RIGHT


func _queued_turn(new_direction: Vector2) -> void:
	if new_direction != -direction:
		new_direction = queued_direction

func _physics_process(_delta: float) -> void:
	if queued_direction != -direction:
		direction = queued_direction

	velocity = direction * SPEED
	rotation = direction.angle()
	move_and_slide()