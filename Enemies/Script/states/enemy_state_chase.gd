class_name EnemyStateChase extends EnemyState
@export var anim_name : String = "chase"
@export var chase_speed : float =40
@export var turn_rate : float =0.25
@export_category("AI")
@export var vision_area : VisionArea
@export var attack_area : Area2D
@export var state_aggro_duration : float = 0.5
@export var next_state : EnemyState
@export var shoot_state : EnemyStateShoot
var _timer : float = 0.0
var _direction : Vector2
var _can_see_palyer : bool = false
# Called when the node enters the scene tree for the first time.
func init() -> void:
	if vision_area:
		vision_area.player_entered.connect(_on_player_enter)
		vision_area.player_exited.connect(_on_player_exit)
	pass

## What happens when the enemy enters this State?
func enter() -> void:
	_timer = state_aggro_duration
	enemy.UpdateAnimation( anim_name )
	if attack_area:
		attack_area.monitoring = true
	#enemy.velocity = _direction * wander_speed
	#enemy.set_direction( _direction )

	pass

## What happens when the enemy exits this State?
func exit() -> void:
	if attack_area:
		attack_area.monitoring = false
	_can_see_palyer = false
	pass

## What happens during the _process update in this State?
func process(_delta : float) -> EnemyState:
	if PlayerManager.player.hp <=0:
		return next_state
	if attack_area.monitoring and PlayerManager.player:
		if attack_area.overlaps_body(PlayerManager.player):
			if shoot_state:
				return shoot_state
	var new_dir : Vector2 = enemy.global_position.direction_to( PlayerManager.player.global_position)
	_direction = lerp(_direction,new_dir,turn_rate)
	enemy.velocity = _direction * chase_speed
	if enemy.set_direction(_direction):
		enemy.UpdateAnimation(anim_name)
	if _can_see_palyer == false:
		_timer -= _delta
		if _timer < 0 :
			return next_state
	else :
		_timer = state_aggro_duration
	return null
func physic(_delta : float) -> EnemyState:
	enemy.move_and_slide()
	return null
 
func _on_player_enter()->void:
	_can_see_palyer = true
	if state_machine.current_state is EnemyStateStun:
		return
	state_machine.change_state(self)
	pass
func _on_player_exit()->void:
	_can_see_palyer = false
	pass
