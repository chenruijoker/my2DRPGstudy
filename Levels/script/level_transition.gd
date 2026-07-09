@tool
class_name LevelTransition extends Area2D

enum SIDE { LEFT, RIGHT, TOP, BOTTOM }

@export_file("*.tscn") var level: String
@export var target_transition_area: String = "LevelTransition"
@export_category("Collision Area Setting")
@export_range(1, 12, 1, "or_greater") var size: int = 2:
	set(_v):
		size = _v
		update_area()

@export var side: SIDE = SIDE.LEFT:
	set(_v):
		side = _v
		update_area()
@export var snap_to_grid: bool = false:
	set(_v):
		_snap_to_grid()

@onready var collision_shape: CollisionShape2D = $CollisionShape2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_area()
	if Engine.is_editor_hint():
		return
	_place_player()
	body_entered.connect(_player_enterd)


# 最好还是用Maker2D
func get_offset() -> Vector2:
	var offset: Vector2 = Vector2.ZERO
	var player_pos = GlobalPlayerManage.player.global_position
	print(side, SIDE.LEFT, SIDE.RIGHT)
	if side == SIDE.LEFT || side == SIDE.RIGHT:
		offset.x = 16
		offset.y = player_pos.y - global_position.y
		if side == SIDE.LEFT:
			offset.x *= -1
		else:
			offset.x = 32
	else:
		offset.y = 16
		offset.x = player_pos.x - global_position.x
		if side == SIDE.TOP:
			offset.y *= -1
	return offset


func _player_enterd(_p: Node2D) -> void:
	GlobalLevelManage.LoadNewLevel(level, target_transition_area, get_offset())


# 这些不要用在自己的项目，写的很差
func _place_player() -> void:
	print("_place_player")
	if name != GlobalLevelManage.target_transition:
		return
	prints("修正位置：", name, GlobalLevelManage.target_transition)
	print(global_position + GlobalLevelManage.position_offset)
	GlobalPlayerManage.set_player_position(global_position + GlobalLevelManage.position_offset)


func update_area() -> void:
	var new_rect: Vector2 = Vector2(32, 32)
	var new_pos: Vector2 = Vector2.ZERO
	if side == SIDE.TOP:
		new_rect.x *= size
		new_pos.y -= 16
	elif side == SIDE.BOTTOM:
		new_rect.x *= size
		new_pos.y += 16
	elif side == SIDE.LEFT:
		new_rect.y *= size
		new_pos.x -= 16
	elif side == SIDE.RIGHT:
		new_rect.y *= size
		new_pos.x += 16
	if collision_shape == null:
		collision_shape = get_node("CollisionShape2D")

	collision_shape.shape.size = new_rect
	collision_shape.position = new_pos


func _snap_to_grid() -> void:
	position.x = round(position.x / 16) * 16
	position.y = round(position.y / 16) * 16
