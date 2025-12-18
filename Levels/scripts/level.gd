class_name Level extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.initialize_player_for_game()
	self.y_sort_enabled = true
	PlayerManager.set_as_parent(self)
	LevelManager.level_load_starter.connect( _free_level )
func _free_level()->void:
	PlayerManager.unparent_player(self)
	queue_free()
