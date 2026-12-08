extends CharacterBody2D

const SPEED := 300.0
const HALF_LENGTH := 122.0
const HALF_WIDTH := 72.0

var direction := Vector2.RIGHT
var queued_direction := Vector2.RIGHT


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("turn_up"):
		_queue_turn(Vector2.UP)
	elif event.is_action_pressed("turn_down"):
		_queue_turn(Vector2.DOWN)
	elif event.is_action_pressed("turn_left"):
		_queue_turn(Vector2.LEFT)
	elif event.is_action_pressed("turn_right"):
		_queue_turn(Vector2.RIGHT)


func _queue_turn(new_direction: Vector2) -> void:
	if new_direction == direction or new_direction == -direction:
		return

	queued_direction = new_direction


func _physics_process(_delta: float) -> void:
	if queued_direction != direction:
		_shift_for_wall_turn()
		direction = queued_direction

	rotation = direction.angle()
	velocity = direction * SPEED
	move_and_slide()


func _shift_for_wall_turn() -> void:
	if not is_on_wall():
		return

	var wall_normal := Vector2.ZERO

	for index in range(get_slide_collision_count()):
		var collision := get_slide_collision(index)
		var candidate_normal := collision.get_normal()

		if direction.dot(candidate_normal) < -0.9:
			wall_normal = candidate_normal
			break

	if wall_normal == Vector2.ZERO:
		return

	if absf(queued_direction.dot(wall_normal)) > 0.1:
		return

	global_position -= wall_normal * (HALF_LENGTH - HALF_WIDTH)
