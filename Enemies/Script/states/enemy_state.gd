class_name EnemyState extends Node
var enemy: Enemy
var states : Array[EnemyState]
var prev_state : EnemyState
var current_state : EnemyState
var state_machine: EnemyStateMachine  
# Called when the node enters the scene tree for the first time.
func init() -> void:
	pass

## What happens when the enemy enters this State?
func enter() -> void:
	pass

## What happens when the enemy exits this State?
func exit() -> void:
	pass

## What happens during the _process update in this State?
func process(_delta : float) -> EnemyState:
	return null
func physic(_delta : float) -> EnemyState: # <<< THÊM HÀM NÀY
	return null 
