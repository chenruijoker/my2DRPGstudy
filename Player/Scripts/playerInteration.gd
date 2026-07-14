class_name PlayerInteraction extends Node2D
@onready var player: Player = $".."


func _ready() -> void:
	player.DirectionChanged.connect(UpdateDirection)
	pass


#其实说实话应该是使用一个交互范围，然后显示E活着Enter交互会更好，唯一需要注意的是交互范围内存在多个怎么处理


func UpdateDirection(new_direction: Vector2) -> void:
	match new_direction:
		Vector2.DOWN:
			rotation_degrees = 0
		Vector2.UP:
			rotation_degrees = 180
		Vector2.LEFT:
			rotation_degrees = 90
		Vector2.RIGHT:
			rotation_degrees = -90
		_:
			rotation_degrees = 0
	pass
