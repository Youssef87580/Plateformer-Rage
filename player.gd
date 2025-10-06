extends CharacterBody2D

# === CONFIG ===
@export var speed := 1
@export var jump_force := -75
@export var gravity := 1100

# === STATE ===
var facing_right := true

# === NODES ===
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	var input_dir := 0
	if Input.is_action_pressed("ui_right"):
		input_dir = 1
	elif Input.is_action_pressed("ui_left"):
		input_dir = -1

	# ---- MOVEMENT ----
	velocity.x = input_dir * speed
	if not is_on_floor():
		velocity.y += gravity * delta

	# ---- FACING ----
	if input_dir != 0:
		var new_facing_right = input_dir > 0
		if new_facing_right != facing_right:
			facing_right = new_facing_right
			sprite.flip_h = not facing_right

		# Run animation while moving on the ground
		if is_on_floor() and sprite.animation != "run":
			sprite.play("run")
	else:
		# Idle animation when standing still on the ground
		if is_on_floor() and sprite.animation != "idle":
			sprite.play("idle")

	# ---- AIR ANIMATIONS ----
	if not is_on_floor():
		if velocity.y < 0:
			if sprite.animation != "jump":
				sprite.play("jump")
		elif velocity.y > 0:
			if sprite.animation != "fall":
				sprite.play("fall")

	# ---- JUMP ----
	elif Input.is_action_just_pressed("ui_up"):
		velocity.y = jump_force
		sprite.play("jump")

	# ---- APPLY MOVEMENT ----
	move_and_slide()
