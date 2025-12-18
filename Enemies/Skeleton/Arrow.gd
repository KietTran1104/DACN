extends Area2D
var speed = 400
var direction = Vector2.LEFT
var damage = 1
# Called when the node enters the scene tree for the first time.
func _physics_process(delta):
	position += direction * speed * delta
func set_direction(dir: Vector2):
	direction = dir
	var sprite = $Sprite2D
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true
func _on_body_entered(body: Node2D):
	if body.is_in_group("wall"):
		queue_free()
	elif body.is_in_group("player"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
func _on_area_entered(area: Area2D) -> void:
	if area is HurtBox:
		area.TakeDamage(self)
		queue_free()
