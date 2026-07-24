extends Node

var aim_position: String
var aim_direction: Array[Vector2]


func change_scene(from_scene: Node2D, to_scene: String, aim: String) -> void:
	aim_position = aim
	from_scene.get_tree().call_deferred("change_scene_to_file", to_scene)
