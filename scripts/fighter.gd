extends CharacterBody3D

@export var player_id=1
@export var speed=5.0
@export var jump_velocity=10.5
@export var health=100.0
@export var attack_distance=2.5
@export var gravity=18.0
@export var damage=5.0

var is_attacking=false
var enemy=null
var attack_timer=0.0

@onready var anim_player=$AnimationPlayer
@onready var health_fill=$HealthBar3D/Fill


func _ready():
	if player_id==2:
		enemy=get_parent().get_node("Player1")


func _physics_process(delta):

	if global_position.y<-2:
		global_position=Vector3(global_position.x,2,global_position.z)
		velocity=Vector3.ZERO

	if not is_on_floor():
		velocity.y-=gravity*delta
	else:
		if velocity.y<0:
			velocity.y=0

	if is_attacking:
		velocity.x=0
		move_and_slide()
		return

	if player_id==1:
		player_control()
	else:
		cpu_control(delta)

	move_and_slide()


func player_control():
	var dir=Input.get_axis("a","d")
	velocity.x=dir*speed

	if Input.is_action_just_pressed("W") and is_on_floor():
		velocity.y=jump_velocity

	if Input.is_action_just_pressed("f"):
		attack()


func cpu_control(delta):
	if enemy==null:
		return

	var distance=global_position.distance_to(enemy.global_position)
	var dir=sign(enemy.global_position.x-global_position.x)

	if distance>attack_distance:
		velocity.x=dir*speed
		play_anim("walk")
	else:
		velocity.x=0
		play_anim("idle")

		attack_timer-=delta
		if attack_timer<=0:
			attack()
			attack_timer=1.0

	if is_on_floor() and randf()<0.01:
		velocity.y=jump_velocity
		


func attack():
	if is_attacking:
		return

	is_attacking=true
	velocity.x=0

	play_anim("punch")

	await get_tree().create_timer(0.2).timeout
	do_hit()

	await get_tree().create_timer(0.3).timeout
	is_attacking=false


func do_hit():
	if enemy==null:
		return

	var dist=global_position.distance_to(enemy.global_position)

	if dist<=attack_distance:
		enemy.take_damage(damage)


func take_damage(amount):
	health-=amount
	update_health_bar()

	if health<=0:
		die()


func update_health_bar():
	if health_fill:
		health_fill.scale.x=clamp(health/100.0,0,1)


func play_anim(name):
	if anim_player and anim_player.has_animation(name):
		anim_player.play(name)


func die():
	if player_id==2:
		var label = Label.new()
		label.text = "YOU WIN"
		label.position = Vector2(400, 200) 
		label.add_theme_font_size_override("font_size", 120)
		add_child(label)
	if player_id==1:
		var label = Label.new()
		label.text = "YOU LOSE"
		label.position = Vector2(400, 200) 
		label.add_theme_font_size_override("font_size", 120)
		add_child(label)
	set_physics_process(false)
	
