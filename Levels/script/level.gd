class_name Level extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.y_sort_enabled = true

	GlobalPlayerManage.set_as_parent(self)
	GlobalLevelManage.LevelLoadStart.connect(free_level)


func free_level() -> void:
	GlobalPlayerManage.unparent_player(self)
	queue_free()
