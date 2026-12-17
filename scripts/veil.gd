extends CanvasLayer

# Shows "Paused" while BootGuard holds the tree. It keeps processing while paused.

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _process(_delta: float) -> void:
	visible = BootGuard.halted
