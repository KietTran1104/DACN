class_name EnemyStateIdle extends EnemyState
@export var anim_name : String = "idle"
@export_category("AI")
@export var state_duration_min : float = 0.5
@export var state_duration_max : float = 1.5
@export var after_idle_state : EnemyState
var _timer : float = 0.0
var _direction : Vector2
# Called when the node enters the scene tree for the first time.
func init() -> void:
	pass

## What happens when the enemy enters this State?
func enter() -> void:
	enemy.velocity  = Vector2.ZERO
	_timer = randf_range(state_duration_min,state_duration_max)
	enemy.UpdateAnimation(anim_name)
	pass

## What happens when the enemy exits this State?
func exit() -> void:
	pass

## What happens during the _process update in this State?
func process(delta : float) -> EnemyState:
	_timer -= delta
	if _timer <= 0:
		return after_idle_state
	return null
func physic(_delta : float) -> EnemyState:
	enemy.move_and_slide()
	return null 
