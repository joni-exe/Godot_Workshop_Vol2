class_name player_class
extends CharacterBody2D

@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var attack_area: Area2D = $Area2D
@onready var attack_image: Sprite2D = $Attack_Sprite
var knockback: Vector2 = Vector2.ZERO


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_area.monitoring = false
	attack_image.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if (knockback != Vector2.ZERO):
		knockback = knockback.move_toward(Vector2.ZERO, PlayerData.data.speed*delta)
		velocity = knockback 
	else:
		var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = direction * PlayerData.data.speed
	move_and_slide()
	
func take_damage(dmg: int):
	PlayerData.data.maxHealth -= dmg
	print("hp is ", PlayerData.data.maxHealth)
	if(PlayerData.data.maxHealth <= 0):
		queue_free()

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("attack"):
		animation.play("ATTACK")
		var overlapping_bodies = attack_area.get_overlapping_bodies()
		for body in overlapping_bodies:
			if body.has_method("take_damage") && !body.is_in_group("player"):
				body.take_damage(20)
				var direction1 = self.global_position.direction_to(body.global_position)
				body.knockback = direction1 * 300

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("ENEMY"):
		body.take_damage(PlayerData.data.attack_damage)
		var direction1 = self.global_position.direction_to(body.global_position)
		body.knockback = direction1 * 300
