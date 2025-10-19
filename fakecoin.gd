extends Area2D

@export var enemy_scene: PackedScene
@export var trigger_distance: float = 40.0

var activated := false

func _ready():
	if $AnimationPlayer:
		$AnimationPlayer.play("idle") # optional animation

func _process(delta):
	if activated:
		return

	var players = get_tree().get_nodes_in_group("players")
	for player in players:
		if global_position.distance_to(player.global_position) < trigger_distance:
			_transform_into_enemy()
			break
func _transform_into_enemy():
	activated = true

	# 🌀 Play shake animation
	if $AnimationPlayer:
		$AnimationPlayer.play("shake")

	# 🌟 Trigger sparkle burst first
	if has_node("SparkleParticles"):
		print("✨ Sparkles activated!")
		$SparkleParticles.emitting=true
		# Wait slightly longer so sparkles have time to show before coin disappears
		await get_tree().create_timer(0.8).timeout
		$SparkleParticles.emitting=false
		

	# 🎵 Play sound
	if has_node("TransformSound"):
		$TransformSound.play()

	# 🧨 Now spawn enemy AFTER particles and sound
	if enemy_scene:
		var enemy = enemy_scene.instantiate()
		enemy.global_position = global_position
		get_parent().add_child(enemy)
		queue_free()
	else:
		print("⚠️ No enemy_scene assigned to FakeCoin!")
		
