extends Area2D
@export var pumpkinfall_speed := 200
@export var bottom_of_the_screen_y := 1152

func _physics_process(delta: float) -> void:
	position.y += pumpkinfall_speed * delta
	if position.y > bottom_of_the_screen_y:
		queue_free()
func _on_sprite_body_entered(body: Node2D) -> void:
	if body.is_in_group("theplayer"):
		if "is_hitting_player" in body and body.is_hitting_player:
			queue_free()
		elif body.has_method("player_die"):
			body.player_die()
