extends Node

# Scripted demo for the preview video. It plays the real opener and feeds input over time.
# It only acts when this scene is run, so opening it in the editor is harmless.
# Set DEMO_NO_CAPTIONS=1 to hide the captions (used for the clean header frame).

const OPENER := "res://scenes/opener.tscn"

var clock := 0.0
var step := 0
var opener: Node = null
var caption: Label

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if Engine.is_editor_hint():
		return
	_make_caption()
	_spawn_opener.call_deferred()
	_say("The panel sits clear of the status bar.")

func _process(delta: float) -> void:
	clock += delta
	match step:
		0:
			if clock > 2.0:
				_report("opener open, may_panel=%s" % opener.rules.may_panel())
				_send_action("leap")
				_say("Space: the panel slides under the status bar.")
				_next()
		1:
			if clock > 4.0:
				_report("leap pulled top to %s, may_panel=%s" % [opener.rules.panel_top, opener.rules.may_panel()])
				_click()
				_say("F or click: rejected. The top is under 48.")
				_next()
		2:
			if clock > 5.0:
				_report("primary rejected, scene=%s" % get_tree().current_scene.name)
				_send_action("halt")
				_say("Escape: paused.")
				_next()
		3:
			if clock > 6.0:
				_report("halted=%s" % BootGuard.halted)
				_send_action("halt")
				_say("Escape again: resumed.")
				_next()
		4:
			if clock > 7.0:
				_report("halted=%s, reset the opener" % BootGuard.halted)
				get_tree().root.remove_child(opener)
				opener.free()
				_spawn_opener()
				_say("Reset. The top is clear again.")
				_next()
		5:
			if clock > 9.0:
				_report("top=%s, may_panel=%s" % [opener.rules.panel_top, opener.rules.may_panel()])
				_click()
				_say("F or click: the panel scene opens.")
				_next()
		6:
			if clock > 10.0:
				_report("primary accepted, scene=%s" % get_tree().current_scene.name)
				_next()

func _next() -> void:
	step += 1

func _spawn_opener() -> void:
	opener = load(OPENER).instantiate()
	get_tree().root.add_child(opener)
	get_tree().current_scene = opener

func _send_action(action: String) -> void:
	var press := InputEventAction.new()
	press.action = action
	press.pressed = true
	Input.parse_input_event(press)
	var lift := InputEventAction.new()
	lift.action = action
	Input.parse_input_event(lift)

func _click() -> void:
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.position = Vector2(540, 220)
	click.pressed = true
	Input.parse_input_event(click)
	var lift := click.duplicate()
	lift.pressed = false
	Input.parse_input_event(lift)

func _make_caption() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	caption = Label.new()
	caption.visible = OS.get_environment("DEMO_NO_CAPTIONS") != "1"
	caption.position = Vector2(60, 1380)
	caption.size = Vector2(960, 240)
	caption.autowrap_mode = TextServer.AUTOWRAP_WORD
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.add_theme_font_size_override("font_size", 48)
	caption.add_theme_font_override("font", load("res://assets/font_m5x7/m5x7.ttf"))
	caption.add_theme_color_override("font_color", Color(1.0, 0.85, 0.4))
	caption.add_theme_color_override("font_outline_color", Color(0.07, 0.05, 0.12))
	caption.add_theme_constant_override("outline_size", 12)
	layer.add_child(caption)

func _say(line: String) -> void:
	caption.text = line

func _report(line: String) -> void:
	print("[demo %.1fs] %s" % [clock, line])
