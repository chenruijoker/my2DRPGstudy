class_name SceneBase extends Node

var player: Player

@export var position_points: Node


func _ready() -> void:
	# 这里控制操作人物的数据、位置
	if player:
		remove_child(player)
	set_player_status_position()


func set_player_status_position() -> void:
	#判断角色是否是爬过来的
	#设置角色血量装备dw
	#设置角色位置
	player = NewPlayerManage.PLAYER.instantiate()
	player.visible = false
	player.process_mode = PROCESS_MODE_DISABLED
	add_child(player)
	for node in position_points.get_children():
		if NewSceneManage.aim_position == node.name or (NewSceneManage.aim_position == "" and node.name == "start_point"):
			prints("node:", node.name)
			player.global_position = node.global_position
			player.visible = true
			player.process_mode = node.PROCESS_MODE_PAUSABLE
	NewSceneManage.aim_position = ""
