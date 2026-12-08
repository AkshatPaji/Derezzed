extends Node2D

const WORLD_SIZE := Vector2(3000, 1800)
const ARENA := Rect2(25, 25, 2950, 1750)
const GRID_SIZE := 176


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#000000"), true)

	draw_rect(ARENA, Color("#011627"), true)

	for x in range( int(ARENA.position.x + GRID_SIZE), int(ARENA.end.x), GRID_SIZE):

		draw_line(Vector2(x, ARENA.position.y), Vector2(x, ARENA.end.y), Color("#00d9ff"))

	for y in range(int(ARENA.position.y + GRID_SIZE), int(ARENA.end.y), GRID_SIZE):
		draw_line(Vector2(ARENA.position.x, y), Vector2(ARENA.end.x, y), Color("#00d9ff"))

	draw_rect(ARENA, Color("#00d9ff"), false, 8.0, true)
