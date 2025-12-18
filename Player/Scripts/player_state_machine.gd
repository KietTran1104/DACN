class_name PlayerStateMachine extends Node

var states : Array[ State ]
var prev_stat : State
var current_stat : State
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	pass #


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	ChangeState(current_stat.Process( delta ) )
	pass
func _physics_process(delta):
	ChangeState(current_stat.Physics( delta ) )
	pass
func _unhandled_input( event ):
	ChangeState( current_stat.HandleInput( event )) 
	pass
func Initialize(_player : Player) -> void:
	states = []
	
	for c in get_children():
		if c is State:
			states.append(c)
	if states.size() == 0:
		return
	states[0].player = _player
	states[0].state_machine = self
	for state in states:
		state.init()
	ChangeState( states[0] )
	process_mode = Node.PROCESS_MODE_INHERIT
 
func ChangeState( new_state : State ) -> void:
	if new_state == null || new_state == current_stat:
		return 
		
	if current_stat:
		current_stat.Exit()
	prev_stat = current_stat
	current_stat = new_state
	current_stat.Enter()
