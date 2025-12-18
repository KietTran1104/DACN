class_name LevelTileMap extends TileMap

# 2
# 3
# 4 # Called when the node enters the scene tree for the first time.
func _ready():
	LevelManager.ChangeTilemapBounds( GetTilemapBounds() )
	pass # Replace with function body.

# 9
func GetTilemapBounds() -> Array[ Vector2 ]:
	var bounds : Array[ Vector2 ] = []
	bounds.append(
		Vector2( get_used_rect().position * rendering_quadrant_size ) + position
	)
	bounds.append(
		Vector2( get_used_rect().end * rendering_quadrant_size ) + position
	)
	return bounds
