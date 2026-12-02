
extends CharacterBody3D

const SPEED: float = 5.0
const GRAVITY = 20.0

var can_deal_damage = false
var max_health = 100
var current_health = 100

@onready var health_bar = get_node("../HUD/Interface/PlayerHealthBar")


func _ready():
	health_bar.max_value = max_health
	health_bar.value = current_health


func _physics_process(delta):
	var direction = Vector3.ZERO

	if Input.is_key_pressed(KEY_W):
		direction.z -= 1
	if Input.is_key_pressed(KEY_S):
		direction.z += 1
	if Input.is_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D):
		direction.x += 1

	direction = direction.normalized()

	velocity.x = direction.x * 5.0
	velocity.z = direction.z * 5.0

	if direction != Vector3.ZERO:
		var target_angle = atan2(direction.x, direction.z)
		rotation.y = lerp_angle(rotation.y, target_angle, 10.0 * delta)

	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0

	if Input.is_action_just_pressed("ui_accept"):
		can_deal_damage = true
		$PlayerAnimations.play("attack")

	move_and_slide()


func _on_sword_hitbox_area_entered(area):
	if can_deal_damage and area.name == "BossHitbox":
		area.get_parent().take_damage(20)
		can_deal_damage = false


func _on_player_animations_animation_finished(anim_name):
	if anim_name == "attack":
		can_deal_damage = false


func take_damage(amount):
	current_health -= amount
	current_health = max(current_health, 0)

	health_bar.value = current_health

	print("Player Health: ", current_health)

	if current_health <= 0:
		print("Player defeated!")

func _on_sword_hitbox_body_entered(_body):
	pass
