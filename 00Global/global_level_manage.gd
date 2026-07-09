extends Node

signal TileMapBoundsChanged(bounds: Array[Vector2])
signal LevelLoadStart
signal LevelLoaded
var current_tilemap_bounds: Array[Vector2]
var target_transition: String
var position_offset: Vector2


func _ready() -> void:
	await get_tree().get_frame()
	LevelLoaded.emit()
	print("发出loaded")


func ChangeTilemapBounds(bounds: Array[Vector2]) -> void:
	current_tilemap_bounds = bounds
	TileMapBoundsChanged.emit(bounds)
	pass


func LoadNewLevel(_level_path: String, _target_transition: String, _position_offset: Vector2) -> void:
	get_tree().paused = true
	target_transition = _target_transition
	position_offset = _position_offset
	await SceneTransition.fade_out()
	LevelLoadStart.emit()

	#这里是确保关卡被移除
	await get_tree().process_frame
	get_tree().change_scene_to_file(_level_path)
	await SceneTransition.fade_in()
	get_tree().paused = false
	await get_tree().process_frame
	LevelLoaded.emit()
	print("发出loaded")
