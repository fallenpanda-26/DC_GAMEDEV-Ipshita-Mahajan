
extends CharacterBody3D

@export var max_health = 100
var current_health = 100
var is_attacking = false
@onready var defeated_message = get_node("../HUD/BossDefeatedMessage")

@onready var health_bar = get_node("../HUD/Interface/BossHealthBar")


func _ready():
	health_bar.max_value = max_health
	health_bar.value = current_health


func take_damage(amount):
	current_health -= amount
	current_health = max(current_health, 0)

	health_bar.value = current_health

	print("Boss Health: ", current_health)

	if current_health <= 0:
		die()


func die():
	print("Boss defeated!")
	defeated_message.visible = true
	queue_free()


func trigger_ground_slam():
	var player = get_node("../Player")
	var player_camera = player.get_node("PlayerCamera")

	player_camera.shake_camera(0.25, 0.3)
	player.take_damage(20)


func _on_attack_range_body_entered(body):
	if body.name == "Player" and not is_attacking:
		is_attacking = true
		$BossAnimations.play("ground_slam")


func _on_boss_animations_animation_finished(anim_name):
	if anim_name == "ground_slam":
		is_attacking = false
