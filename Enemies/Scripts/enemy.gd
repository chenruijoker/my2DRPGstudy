class_name Enemy extends CharacterBody2D

#哥布林追逐的代码真的写的不好

signal direction_changed(new_dir: Vector2)
signal enemy_damaged(hurt_box: HurtBox)
signal enemy_destroy(hurt_box: HurtBox)

@export var hp: int = 3

const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]

var basic_direction: Vector2 = Vector2.DOWN
var direction: Vector2 = Vector2.ZERO
var player: Player
var is_invincible: bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var enemy_state_machine: EnemyStateMachine = $EnemyStateMachine


func _ready() -> void:
	enemy_state_machine.initialize(self)
	player = GlobalPlayerManage.player
	$HitBox.Damaged.connect(_take_damage)
	pass  # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()


func set_direction(new_direction: Vector2) -> bool:
	direction = new_direction
	if direction == Vector2.ZERO:
		return false
	var direction_id: int = int(round((direction + basic_direction * 0.1).angle() / TAU * DIR_4.size()))
	var new_dir = DIR_4[direction_id]
	if new_dir == basic_direction:
		return false
	basic_direction = new_dir
	direction_changed.emit()
	sprite_2d.scale.x = -1 if basic_direction == Vector2.LEFT else 1
	return true


func animation_direction() -> String:
	if basic_direction == Vector2.DOWN:
		return "down"
	elif basic_direction == Vector2.UP:
		return "up"
	else:
		return "side"


func update_animation(state: String) -> void:
	animation_player.play(state + "_" + animation_direction())
	pass


func _take_damage(hurt_box: HurtBox) -> void:
	if is_invincible == true:
		return
	hp -= hurt_box.damage
	if hp > 0:
		enemy_damaged.emit(hurt_box)
	else:
		enemy_destroy.emit(hurt_box)
