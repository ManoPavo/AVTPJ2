extends Node3D

@onready var p1 = $Player1
@onready var p2 = $Player2

func _process(_delta):
	
	if p1.is_attacking and p1.global_position.distance_to(p2.global_position) < 1.5:
		p2.take_damage(0.5)
	
	if p2.is_attacking and p2.global_position.distance_to(p1.global_position) < 1.5:
		p1.take_damage(0.5)
