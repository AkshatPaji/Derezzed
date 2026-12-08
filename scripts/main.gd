extends Node2D

const SCREEN_SIZE := Vector2(1152, 648)
const ARENA := Rect2(25, 25, 1102, 598)
const GRID_SIZE := 32

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, SCREEN_SIZE), Color("#05070d"), true)

	draw_rect(ARENA, Color("07111d"), true)

	for x in range( int(ARENA.position.x + GRID_SIZE), int(ARENA.end.x), GRID_SIZE):

		draw_line(Vector2(x, ARENA.position.y), Vector2(x, ARENA.end.y), Color(0.1, 0.45, 1.0, 0.12))

	for y in range(int(ARENA.position.y + GRID_SIZE), int(ARENA.end.y), GRID_SIZE):



		draw_line(Vector2(ARENA.position.x, y), Vector2(ARENA.end.x, y), Color(0.1, 0.45, 1.0, 0.12))

	draw_rect(ARENA, Color("#00d9ff"), false, 4.0, true)
