class_name  HeartGUI extends Control
@onready var sprite =$Sprite2D

# Khai báo biến value với setter
var value : int = 2:
	set( _value ):
		value = _value  # Cập nhật giá trị
		update_sprite()  # Gọi hàm cập nhật sprite

# Hàm cập nhật frame của sprite
func update_sprite() -> void:
	sprite.frame = value  # Gán frame dựa trên giá trị value
