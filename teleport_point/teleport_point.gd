class_name TeleportPoint extends Area2D

@export_file("*.tscn") var scene: String
@export var aim_position: String


func _on_body_entered(_p: Node2D) -> void:
	print("有什么进来了")  # Replace with function body.
	#print(scene)
	#print(owner)
	#var scene_tree = get_tree()
	#print(scene_tree)wa
	## 先删除
	#scene_tree.call_deferred("change_scene_to_file", scene)
	if _p is Player:
		NewSceneManage.change_scene(owner, scene, aim_position)
