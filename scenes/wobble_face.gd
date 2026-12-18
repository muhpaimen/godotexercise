extends Node2D

@export var speed = -500


func _physics_process(delta: float) -> void:
	position += transform.x * delta * speed




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("facestop"):
		speed = 0
		print("Face stopped")
