extends Node

signal interact_pressed

const PLAYER = preload("uid://bx3ye3mc5h84j")

const INVENTORY_DATA: InventoryData = preload("res://GUI/pause_menu/inventoty/player_inventory.tres")

var player: Player
var player_spawned: bool = false


func _ready() -> void:
	add_player_instance()
	await get_tree().create_timer(0.2).timeout
	player_spawned = true


func add_player_instance() -> void:
	player = PLAYER.instantiate()
	add_child(player)
	pass


# 其实完全可以用maker2D 节点
func set_player_position(_new_position: Vector2) -> void:
	prints("更换人物位置：", _new_position)
	player.global_position = _new_position
	pass


func set_health(hp: int, max_hp: int) -> void:
	player.hp = hp
	player.max_hp = max_hp
	player.update_hp(0)


func set_as_parent(_p: Node2D) -> void:
	if is_instance_valid(player):
		return
	if player.get_parent():
		player.get_parent().remove_child(player)
	_p.add_child(player)


func unparent_player(_p: Node2D) -> void:
	if is_instance_valid(player):
		return
	_p.remove_child(player)
