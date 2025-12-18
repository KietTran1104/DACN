class_name plant extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$HitBox.Damaged.connect(TakeDamage)
	pass

func TakeDamage(damage : HurtBox) -> void:
	queue_free()
	pass
