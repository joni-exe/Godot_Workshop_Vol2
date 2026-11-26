extends CharacterBody2D

@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var attack_area: Area2D = $Area2D
@onready var attack_image: Sprite2D = $Attack_Sprite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_area.monitoring = false
	attack_image.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * PlayerData.data.speed
	move_and_slide()
	
func take_damage(dmg: int):
	PlayerData.data.maxHealth -= dmg
	print("hp is ", PlayerData.data.maxHealth)
	if(PlayerData.data.maxHealth <= 0):
		queue_free()

func _unhandled_input(event: InputEvent) -> void:
	if (Input.is_action_just_pressed("attack")):
		animation.play("ATTACK")
