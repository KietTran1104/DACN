class_name Enemy
extends CharacterBody2D

signal direction_changed( new_direction : Vector2 )
signal enemy_damaged(hurt_box : HurtBox)
signal enemy_destroyed(hurt_box : HurtBox)
const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]
const ARROW_SCENE = preload("res://Enemies/Skeleton/Arrow.tscn")
@onready var arrow_spawn_point: Marker2D = get_node_or_null("ArrowSpawnPoint")
@export var hp: int = 4
var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
var player : Player
var invulnerable : bool = false

@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var sprite : Sprite2D = $Sprite2D
@onready var hit_box : HitBox =$HitBox
@onready var state_machine : EnemyStateMachine = $EnemyStateMachine
# Called when the node enters the scene tree for the first time.
func spawn_arrow():
	var arrow_instance = ARROW_SCENE.instantiate()
	arrow_instance.global_position = arrow_spawn_point.global_position
	var direction_vector = cardinal_direction
	if arrow_instance.has_method("set_direction"):
		arrow_instance.set_direction(direction_vector)
	get_parent().add_child(arrow_instance)
	pass
func _ready() -> void:
	state_machine.initialize(self )
	hit_box.Damaged.connect(TakeDamage)
	pass # Replace with function body.

func _process(_delta: float) -> void:
	player = PlayerManager.player
	pass
	
func set_direction(_new_direction : Vector2) -> bool:
	direction = _new_direction
	if direction == Vector2.ZERO:
		return false

	var direction_id : int = int( round(
		( direction + cardinal_direction * 0.1 ).angle()
		/ TAU * DIR_4.size()
	))
	var new_dir = DIR_4[ direction_id ]

	if new_dir == cardinal_direction:
		return false

	cardinal_direction = new_dir
	direction_changed.emit(new_dir)
	sprite.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	return true
func UpdateAnimation(state) -> void:
	animation_player.play(state + "_" + AnimDirection() )	
	pass
	
	
func AnimDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else :
		return "side"
func TakeDamage(hurt_box : HurtBox) -> void:
	if invulnerable == true :
		return
		
	hp -=hurt_box.damage
	if hp > 0:
		enemy_damaged.emit(hurt_box )
	else:
		enemy_destroyed.emit(hurt_box )
# Trong class Enemy
func _on_invulnerability_timer_timeout() -> void:
	invulnerable = false
	
