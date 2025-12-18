class_name EnemyStateShoot extends EnemyState
@export var anim_name : String = "shoot"
@export var next_state : EnemyStateChase
var _animation_finished : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func enter() -> void:
	enemy.UpdateAnimation(anim_name)
	_animation_finished = false
	enemy.animation_player.animation_finished.connect(_on_animation_finished)
	pass
func exit() -> void:
	# Ngắt kết nối để tránh lỗi khi chuyển sang trạng thái khác
	enemy.animation_player.animation_finished.disconnect(_on_animation_finished)
	pass
func process(_delta : float) -> EnemyState:
	# Chờ animation Shoot hoàn thành
	if _animation_finished:
		return next_state 
	return null
func physic(_delta : float) -> EnemyState:
	# Giữ nguyên vị trí trong khi bắn
	enemy.velocity = Vector2.ZERO
	enemy.move_and_slide()
	return null
func _on_animation_finished(_anim_name : String) -> void:
	if _anim_name == anim_name:
		_animation_finished = true
