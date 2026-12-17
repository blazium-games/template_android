extends ColorRect

# Mock Android status bar: the clock is a Label child, signal, wifi and battery are drawn here.

const INK := Color(0.93, 0.9, 1.0)

func _draw() -> void:
	_draw_wifi(Vector2(858, 40))
	_draw_signal(Vector2(890, 38))
	_draw_battery(Vector2(956, 13))

func _draw_wifi(tip: Vector2) -> void:
	for ring in 3:
		draw_arc(tip, 8.0 + ring * 8.0, -PI * 0.75, -PI * 0.25, 12, INK, 3.0)

func _draw_signal(base: Vector2) -> void:
	for i in 4:
		var tall := 7.0 + i * 6.0
		draw_rect(Rect2(base.x + i * 10.0, base.y - tall, 6.0, tall), INK)

func _draw_battery(at: Vector2) -> void:
	draw_rect(Rect2(at, Vector2(56, 22)), INK, false, 3.0)
	draw_rect(Rect2(at + Vector2(56, 6), Vector2(5, 10)), INK)
	draw_rect(Rect2(at + Vector2(6, 6), Vector2(38, 10)), INK)
