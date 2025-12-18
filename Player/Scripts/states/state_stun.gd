class_name State_Stun
extends State

@export var knockback_speed : float = 100
@export var decelerate_speed : float = 10
@export var invulnerable_duration : float = 1.0
var hurt_box : HurtBox
var direction :Vector2
var next_state : State = null
@onready var idle : State = $"../Idle" 
@onready var death : State_Death =  $"../Death"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func init()-> void:
	player.player_damaged.connect(_player_damaged)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Enter() -> void:
	player.UpdateAnimation("stun")
	player.animation_player.animation_finished.connect(_animation_finished) 
	direction = player.global_position.direction_to(hurt_box.global_position)
	player.velocity = direction * -knockback_speed
	player.SetDirection()
	player.make_invulnerable(invulnerable_duration)
	player.effect_animation_player.play("damaged")
	pass
func Exit() -> void:
	next_state=null
	player.animation_player.animation_finished.disconnect(_animation_finished) 
	
	pass
func Process(_delta: float) -> State:

	return next_state

func Physics( _delta : float ) -> State:
	return null 
func HandleInput(_event: InputEvent) -> State:
	return null
func _player_damaged(_hurt_box : HurtBox)-> void:
	hurt_box=_hurt_box
	if state_machine.current_stat !=death:
		state_machine.ChangeState(self)
	
	pass
func _animation_finished(_a : String)->void :
	next_state=idle
	if player.hp<=0:
		next_state=death
