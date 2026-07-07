extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	if GlobalPlayerManage.player_spawned == false:
		GlobalPlayerManage.set_player_position(global_position)
		GlobalPlayerManage.player_spawned = true
