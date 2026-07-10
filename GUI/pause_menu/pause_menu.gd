extends CanvasLayer

signal shown
signal hidden

@onready var button_save: Button = $Control/VBoxContainer/Button_Save
@onready var button_load: Button = $Control/VBoxContainer/Button_Load
@onready var item_description: Label = $Control/ItemDescription
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var is_pause: bool = false


func _ready() -> void:
	hide_pause_menu()
	button_save.pressed.connect(_on_save_pressed)
	button_load.pressed.connect(_on_load_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if !is_pause:
			show_pause_menu()
		else:
			hide_pause_menu()
		get_viewport().set_input_as_handled()


func show_pause_menu() -> void:
	get_tree().paused = true
	is_pause = true
	visible = true
	shown.emit()


func hide_pause_menu() -> void:
	get_tree().paused = false
	is_pause = false
	visible = false
	hidden.emit()


func _on_save_pressed() -> void:
	if !is_pause:
		return
	SaveManage.save_game()
	hide_pause_menu()


func _on_load_pressed() -> void:
	if !is_pause:
		return
	SaveManage.load_game()
	hide_pause_menu()


func update_item_desc(desc: String) -> void:
	item_description.text = desc


func play_audio(audio: AudioStream) -> void:
	audio_stream_player.stream = audio
	audio_stream_player.play()
