class_name EnemyStateStun extends EnemyState

@export var anim_name : String = "stun"
@export var knockback_speed : float = 20
@export var decelerate_speed : float = 10
@export_category("AI")
@export var state_animation_duration : float = 0.5
@export var state_cycles_min : int = 1
@export var state_cycles_max : int = 3
@export var next_state : EnemyState
var _damage_position : Vector2
var _direction : Vector2
var _animation_finished : bool = false

# Called when the node enters the scene tree for the first time.
func init() -> void:
	enemy.enemy_damaged.connect(_on_enemy_damaged)
	pass

## What happens when the enemy enters this State?
func enter() -> void:
	enemy.invulnerable = true 
	_animation_finished = false
	# LƯU Ý: _direction chưa được khởi tạo ở đây!
	_direction = enemy.global_position.direction_to(_damage_position)
	enemy.velocity = _direction * -knockback_speed
	enemy.set_direction(_direction)
	enemy.UpdateAnimation(anim_name)
	enemy.animation_player.animation_finished.connect(_on_animation_finished)
	pass

## What happens when the enemy exits this State?
func exit() -> void:
	
	enemy.invulnerable = false
	enemy.animation_player.animation_finished.disconnect(_on_animation_finished)
	pass

## What happens during the _process update in this State?
func process(_delta : float) -> EnemyState:
	if _animation_finished == true:
		return next_state
		
	# Giảm tốc độ
	enemy.velocity -= enemy.velocity * decelerate_speed * _delta
	return null

func physic(_delta : float) -> EnemyState:
	# LƯU Ý: Nếu enemy là CharacterBody2D, cần gọi move_and_slide() ở đây
	enemy.move_and_slide() 
	return null
	
func _on_enemy_damaged(hurt_box : HurtBox) -> void:
	_damage_position = hurt_box.global_position
	state_machine.change_state(self)
func _on_animation_finished(_a : String ) ->void:
	_animation_finished = true 
