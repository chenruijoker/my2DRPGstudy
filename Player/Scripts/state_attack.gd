class_name StateAttack extends State

@export var attack_sound: AudioStream
@export_range(1, 20, 0.5) var decelerate_speed: float = 5
var attacking: bool = false

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var idle: StateIdle = $"../Idle"
@onready var walk: StateWalk = $"../Walk"
@onready var attack_animation: AnimationPlayer = $"../../Sprite2D/AttackEffect/AnimationPlayer"
@onready var audio: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D"
@onready var hurt_box: HurtBox = %AttackHurtBox


func Enter() -> void:
	player.UpdateAnimation("attack")
	attack_animation.play("attack_" + player.AnimationDirection())
	animation_player.animation_finished.connect(EndAttack)
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9, 1.1)  # 调整攻击音高
	audio.play()
	attacking = true
	await get_tree().create_timer(0.075).timeout
	if attacking == true:
		hurt_box.monitoring = true
	pass


func Exit() -> void:
	animation_player.animation_finished.disconnect(EndAttack)
	attacking = false
	hurt_box.monitoring = false


func Process(_delta: float) -> State:
	#player.velocity = Vector2.ZERO
	player.velocity -= player.velocity * decelerate_speed * _delta
	if attacking == false:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	return null


func Physics(_delta: float) -> State:
	return null


func HandleInput(_event: InputEvent) -> State:
	return null


func EndAttack(_newAniName: String) -> void:
	attacking = false
	hurt_box.monitoring = false
