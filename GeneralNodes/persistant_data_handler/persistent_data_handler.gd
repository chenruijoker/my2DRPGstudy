class_name PersistentDataHandler extends Node

signal data_loaded
var value: bool = false


func _ready() -> void:
	print(_get_name())


func set_value() -> void:
	SaveManage.add_persistent_value(_get_name())


func get_value() -> void:
	value = SaveManage.check_persistent_value(_get_name())
	data_loaded.emit()


#表示私有
func _get_name() -> String:
	return get_tree().current_scene.scene_file_path + "/" + get_parent().name + "/" + name
