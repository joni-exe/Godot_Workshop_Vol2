class_name enemy_class
extends CharacterBody2D

@export var STATS: stats
@export var player: CharacterBody2D
var knockback: Vector2 = Vector2.ZERO
var current_health: float

func _ready() -> void:
	if stats:
		STATS = STATS.duplicate(true)
		current_health = STATS.maxHealth
	if not player:
		player = get_tree().get_first_node_in_group("player") as Node2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if (player):
		if knockback != Vector2.ZERO:
			knockback = knockback.move_toward(Vector2.ZERO, PlayerData.data.speed*delta)
			velocity = knockback 
		else:
			var direction: Vector2 = self.global_position.direction_to(player.global_position)
			velocity = direction * STATS.speed
		move_and_slide()

func take_damage(dmg: int):
	current_health -= dmg
	print("enemy hp is ", current_health)
	if(current_health <= 0):
		queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.is_in_group("PLAYER")):
		body.take_damage(20)
		
		var direction1 = -self.global_position.direction_to(body.global_position)
		knockback = direction1 * 300
		var direction2 = self.global_position.direction_to(body.global_position)
		body.knockback = direction2 * 400
		
