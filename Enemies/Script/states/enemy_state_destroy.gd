class_name EnemyStateDestroy extends EnemyState
const PICKUP = preload("res://Items/item_pickup/item_pickup.tscn")
@export var anim_name : String = "destroy"
@export var knockback_speed : float = 20
@export_category("Item Drops")

@export var drops : Array[DropData]
@export var decelerate_speed : float = 10
@export_category("AI")
@export var state_animation_duration : float = 0.4
@export var state_cycles_min : int = 1
@export var state_cycles_max : int = 3
var _damage_position : Vector2

var _direction : Vector2

# Called when the node enters the scene tree for the first time.
func init() -> void:
	enemy.enemy_destroyed.connect(_on_enemy_destroyed)
	pass

## What happens when the enemy enters this State?
func enter() -> void:
	enemy.invulnerable = true 
	# LƯU Ý: _direction chưa được khởi tạo ở đây!
	_direction = enemy.global_position.direction_to(_damage_position )
	enemy.set_direction(_direction)
	enemy.velocity = _direction * -knockback_speed
	enemy.UpdateAnimation(anim_name)
	enemy.animation_player.animation_finished.connect(_on_animation_finished)
	disable_hurt_box()
	drop_item()
	pass

## What happens when the enemy exits this State?
func exit() -> void:
	
	
	pass

## What happens during the _process update in this State?
func process(_delta : float) -> EnemyState:
		
	# Giảm tốc độ
	enemy.velocity -= enemy.velocity * decelerate_speed * _delta
	return null

func physic(_delta : float) -> EnemyState:
	# LƯU Ý: Nếu enemy là CharacterBody2D, cần gọi move_and_slide() ở đây
	enemy.move_and_slide() 
	return null
	
func _on_enemy_damaged() -> void:
	state_machine.change_state(self)
func _on_animation_finished(_a : String ) ->void:
	enemy.queue_free()
func _on_enemy_destroyed(hurt_box : HurtBox) -> void :
	_damage_position = hurt_box.global_position
	state_machine.change_state(self )
func disable_hurt_box()->void:
	var hurt_box : HurtBox = enemy.get_node_or_null("HurtBox")
	if hurt_box:
		hurt_box.monitoring = false
func drop_item()->void:
	if drops.size() == 0:
		return
	for i  in drops.size():
		if drops[ i ]== null or drops[i].item == null :
			continue
		var drop_count : int = drops[ i ].get_drop_count()
		for j in drop_count:
			var drop : ItemPickup = PICKUP.instantiate() as  ItemPickup
			
			drop.item_data = drops[i].item
			enemy.get_parent().call_deferred("add_child", drop )
			drop.global_position = enemy.global_position
			drop.velocity = enemy.velocity.rotated(randf_range(-20, 20) ) * randf_range(-20, 20)
	pass
