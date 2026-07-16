class_name VisionArea extends Area2D

signal player_entered
signal player_exited


func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)


func on_body_entered(_b: Node2D) -> void:
	if _b is Player:
		player_entered.emit()

	var p = get_parent()
	if p is Enemy:
		p.direction_changed.connect(on_direction_changed)


func on_body_exited(_b: Node2D) -> void:
	if _b is Player:
		player_exited.emit()


func on_direction_changed(new_dir: Vector2) -> void:
	match new_dir:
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
