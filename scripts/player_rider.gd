extends CharacterBody2D

const SPEED := 180.0
const BIKE_COLOR := Color("#00d9ff")

var direction := Vector2.RIGHT


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("turn_up") and direction != Vector2.DOWN:
		direction = Vector2.UP
	elif Input.is_action_pressed("turn_down") and direction != Vector2.UP:
		direction = Vector2.DOWN
	elif Input.is_action_pressed("turn_left") and direction != Vector2.RIGHT:
		direction = Vector2.LEFT
	elif Input.is_action_pressed("turn_right") and direction != Vector2.LEFT:
		direction = Vector2.RIGHT

	velocity = direction * SPEED
	rotation = direction.angle()
	move_and_slide()

func _draw() -> void:
	draw_rect(Rect2(Vector2(-15, 15), Vector2(30, 30)), BIKE_COLOR, true)

	draw_rect(Rect2(Vector2(4.0, -5.0), Vector2(6.0, 6.0)), Color("#eaffff"), true)
