extends Node

const SAVE_PATH = "user://"

signal game_loaded
signal game_saved

var current_save: Dictionary = {scene_path = "", player = {hp = 1, max_hp = 1, pos_x = 0, pos_y = 0}, items = [], persistence = [], quest = []}


func save_game() -> void:
	print("save_game")
	#save_A()
	save_B()
	pass


func load_game() -> void:
	print("load_game")
	#load_A()
	load_B()
	pass


func save_B() -> void:
	# 在桌面写一句话
	var desktop = OS.get_system_dir(OS.SYSTEM_DIR_DESKTOP)
	var file_path = desktop + "/测试文本.txt"
	var file = FileAccess.open(file_path, FileAccess.WRITE)
	if file:
		# 写入一句话
		file.store_string("这里是你要写的一句话")
		file.close()
		print("文件已生成在桌面")
	else:
		print("创建文件失败")
	print("===save===")
	var data = MyData.new()
	var p: Player = GlobalPlayerManage.player
	data.hp = p.hp
	data.max_hp = p.max_hp
	data.play_position = p.global_position
	for c in get_tree().root.get_children():
		if c is Level:
			data.scene_path = c.scene_file_path
	# 可以选择 tres 的后缀
	prints(data.hp, data.max_hp)
	ResourceSaver.save(data, SAVE_PATH + "mydata.res")


func load_B() -> void:
	print("===load===")
	var data = ResourceLoader.load(SAVE_PATH + "mydata.res") as MyData
	GlobalLevelManage.LoadNewLevel(data.scene_path, "", Vector2.ZERO)
	prints(data.hp, data.max_hp, data.scene_path)
	await GlobalLevelManage.LevelLoadStart
	GlobalPlayerManage.set_player_position(data.play_position)
	GlobalPlayerManage.set_health(data.hp, data.max_hp)
	pass


# 原视频的教学方式
func save_A() -> void:
	update_player_data()
	update_scene_path()
	var file := FileAccess.open(SAVE_PATH + "save.sav", FileAccess.WRITE)
	var save_json = JSON.stringify(current_save)
	file.store_line(save_json)
	game_saved.emit()


func load_A() -> void:
	var file := FileAccess.open(SAVE_PATH + "save.sav", FileAccess.READ)
	var json := JSON.new()
	json.parse(file.get_line())
	var save_dict: Dictionary = json.data as Dictionary
	current_save = save_dict
	GlobalLevelManage.LoadNewLevel(current_save.scene_path, "", Vector2.ZERO)
	await GlobalLevelManage.LevelLoadStart
	GlobalPlayerManage.set_player_position(Vector2(current_save.player.pos_x, current_save.player.pos_y))
	GlobalPlayerManage.set_health(current_save.player.hp, current_save.player.max_hp)
	await GlobalLevelManage.LevelLoaded
	game_loaded.emit()


func update_player_data() -> void:
	var p: Player = GlobalPlayerManage.player
	current_save.player.hp = p.hp
	current_save.player.max_hp = p.max_hp
	current_save.player.pos_x = p.global_position.x
	current_save.player.pos_y = p.global_position.y


func update_scene_path() -> void:
	var p: String = ""
	for c in get_tree().root.get_children():
		if c is Level:
			p = c.scene_file_path
	current_save.scene_path = p
