class_name coin extends Node2D
@onready var anim_player: AnimationPlayer = $Sprite2D/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	anim_player.play("spin")
	$HitBox.Damaged.connect(TakeDamage)
	pass

func TakeDamage(_damage: int) -> void:
	queue_free()
	pass
