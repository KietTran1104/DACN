extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.initialize_player_for_game()
	await get_tree().process_frame
	PlayerManager.set_player_position(global_position)
	visible = false
	pass
