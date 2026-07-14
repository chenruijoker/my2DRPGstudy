class_name Player extends CharacterBody2D

signal DirectionChanged(new_direction: Vector2)
signal player_damage(hurt_box: HurtBox)

const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]
var direction: Vector2 = Vector2.ZERO
var cardinal_direction: Vector2 = Vector2.DOWN
var is_invincible: bool = false
var hp: int = 6
var max_hp = 6
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var state_machine: PlayerStateMachine = $StateMachine
@onready var hit_box: HitBox = $HitBox

@onready var effect_animation: AnimationPlayer = $EffectAnimation


func _ready() -> void:
	GlobalPlayerManage.player = self
	state_machine.Initialize(self)
	hit_box.Damaged.connect(take_damage)
	update_hp(99)
	pass  # Replace with function body.


func _process(_delta: float) -> void:
	direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down")).normalized()
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()


func SetDirection() -> bool:
	if direction == Vector2.ZERO:
		return false
	# 加这个cardinal——direction的目的是尊重玩家最开始的方向键位，斜着走的时候用的
	var direction_id: int = int(round((direction + cardinal_direction * 0.1).angle() / TAU * DIR_4.size()))
	var new_dir = DIR_4[direction_id]
	if new_dir == cardinal_direction:
		return false
	cardinal_direction = new_dir
	# 控制交互的格子方向
	DirectionChanged.emit(new_dir)
	sprite_2d.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	return true


func UpdateAnimation(state: String) -> void:
	animation_player.play(state + "_" + AnimationDirection())
	pass


func take_damage(hurt_box: HurtBox) -> void:
	if is_invincible == true:
		return
	update_hp(-hurt_box.damage)
	player_damage.emit(hurt_box)
	if hp < 1:
		update_hp(99)
	pass


func update_hp(delta: int) -> void:
	hp = clamp(hp + delta, 0, max_hp)
	PlayerHub.update_hp(hp, max_hp)
	pass


func set_invincible(duration: float) -> void:
	is_invincible = true
	hit_box.monitoring = false
	await get_tree().create_timer(duration).timeout
	is_invincible = false
	hit_box.monitoring = true
	pass


func AnimationDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else:
		return "side"
