extends Area2D

@export var enemy_scene: PackedScene
@export var trigger_distance: float = 40.0

var activated := false

func _ready():
	$AnimationPlayer.play("idle") # optional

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
	$AnimationPlayer.play("shake") # optional
	await get_tree().create_timer(0.5).timeout

	var enemy = enemy_scene.instantiate()
	enemy.global_position = global_position
	get_parent().add_child(enemy)
	queue_free()
