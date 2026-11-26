extends CharacterBody2D

@export var STATS: stats
@export var player: CharacterBody2D


func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if (player):
		var direction: Vector2 = global_position.direction_to(player.global_position)
		velocity = direction * STATS.speed
		move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.is_in_group("PLAYER")):
		body.take_damage(20)
