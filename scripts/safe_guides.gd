extends Node2D

# Dashed safe-area guide: the 48 px line under the status bar, side margins, and the nav bar edge.

const GUIDE := Color(0.68, 0.25, 0.87, 0.75)
const TOP := 48.0
const SIDE := 48.0
const BOTTOM := 1872.0
const WIDE := 1080.0

func _draw() -> void:
	draw_dashed_line(Vector2(0, TOP), Vector2(WIDE, TOP), GUIDE, 4.0, 18.0)
	draw_dashed_line(Vector2(0, BOTTOM), Vector2(WIDE, BOTTOM), GUIDE, 4.0, 18.0)
	draw_dashed_line(Vector2(SIDE, TOP), Vector2(SIDE, BOTTOM), GUIDE, 2.0, 14.0)
	draw_dashed_line(Vector2(WIDE - SIDE, TOP), Vector2(WIDE - SIDE, BOTTOM), GUIDE, 2.0, 14.0)
