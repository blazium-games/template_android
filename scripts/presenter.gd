extends Node2D

const Rules = preload("res://scripts/rules.gd")
const OK_INK := Color(0.55, 0.95, 0.7)
const NO_INK := Color(1.0, 0.45, 0.5)
const HINT_INK := Color(0.78, 0.72, 0.9)
const BAR_INK := Color(0.07, 0.05, 0.12)
var rules = Rules.new()
var mark: Control
var notice: Label
var leaving := false

func _ready() -> void:
	var lens: Camera2D = get_node("SheetLens")
	lens.make_current()
	mark = get_node("PanelMark")
	notice = get_node("Notice")
	rules.panel_top = mark.offset_top
	_say("Tap or F opens the panel. Space slides it under the bar.", HINT_INK)

func _unhandled_input(event: InputEvent) -> void:
	if leaving:
		return
	if event.is_action_pressed("leap"):
		_tuck()
		return
	if event.is_action_pressed("primary"):
		if rules.may_panel():
			_accept()
		else:
			_reject()

# Space: pull the panel top under the status bar.
func _tuck() -> void:
	rules.panel_top = 0.0
	$Tap.play()
	var slide := create_tween()
	slide.tween_property(mark, "position:y", rules.panel_top, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_say("Panel top is now %d px, under the status bar." % int(rules.panel_top), HINT_INK)

func _reject() -> void:
	$Reject.play()
	_say("Rejected: top %d px is under the bar (needs %d)." % [int(rules.panel_top), int(Rules.BAR)], NO_INK)
	var shake := create_tween()
	for dx in [18.0, -14.0, 9.0, -5.0, 0.0]:
		shake.tween_property(mark, "position:x", 48.0 + dx, 0.05)
	var bar: ColorRect = get_node("StatusBar")
	var flash := create_tween()
	flash.tween_property(bar, "color", Color(0.6, 0.12, 0.22), 0.08)
	flash.tween_property(bar, "color", BAR_INK, 0.4)

func _accept() -> void:
	leaving = true
	$Confirm.play()
	_say("Accepted: the top is clear. Opening the panel scene.", OK_INK)
	var pulse := create_tween()
	pulse.tween_property(mark, "modulate", Color(1.4, 1.4, 1.4), 0.12)
	pulse.tween_property(mark, "modulate", Color.WHITE, 0.2)
	await get_tree().create_timer(0.35).timeout
	_go("res://scenes/panel.tscn")

func _say(line: String, ink: Color) -> void:
	notice.text = line
	notice.add_theme_color_override("font_color", ink)

func _go(next_path: String) -> void:
	get_tree().change_scene_to_file(next_path)
