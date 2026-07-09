class_name Plant extends Node2D


func TakeDamage(hurt_box: HurtBox) -> void:
	queue_free()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HitBox.Damaged.connect(TakeDamage)
