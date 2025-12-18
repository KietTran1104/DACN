class_name State_Death extends State
@export var exhaust_audio : AudioStream
@onready var audio : AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"


func init()-> void :
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Enter() -> void:
	player.animation_player.play("death")
	audio.stream=exhaust_audio
	player.hurt_box.monitoring = false
	await player.animation_player.animation_finished
	PlayerHud.show_game_over_screen()
	audio.play()
	pass
func Exit() -> void:
	pass
func Process( _delta : float ) -> State:
	player.velocity = Vector2.ZERO
	return null
func Physics( _delta : float ) -> State:
	return null 
func HandleInput( _event: InputEvent ) -> State:
	return null
 
