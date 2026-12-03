extends CharacterBody3D

var speed 
const WALK_SPEED = 7
const SPRINT_SPEED = 9
const JUMP_VELOCITY = 7
const SENSITIVITY = 0.01

#bob variables
const BOB_FREQ = 2.0
const BOB_AMP = 0.08
var t_bob = 0.0


var step_timer = 0.0
var current_step = null

#fov var
const BASE_FOV = 75.0 
const FOV_CHANGE = 1.5
@onready var head = $head
@onready var camera = $head/Camera3D



func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		head.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-40), deg_to_rad(60))


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	#handle sprint
	if Input.is_action_pressed("sprint"):
		speed = SPRINT_SPEED
	else:
		speed = WALK_SPEED
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction: Vector3 = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = 0
		velocity.z = 0
		
	# HEAD BOB
	t_bob += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = _headbob(t_bob)
	
	#fov 
	var velocity_clamped = clamp(velocity.length (), 0.5, SPRINT_SPEED * 2)
	var target_fov = BASE_FOV + FOV_CHANGE * velocity_clamped 
	camera.fov = lerp(camera.fov, target_fov, delta *  8.0)
	
	move_and_slide()
	
	_footsteps(delta)
	
	
func _headbob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ) * BOB_AMP
	pos.x = cos(time * BOB_FREQ / 2) * BOB_AMP
	return pos

func _footsteps(delta):
	var moving = is_on_floor() and velocity.length() > 0.5
	if not moving:
		step_timer = 0.0
		_stop_steps()
		return
	var sprinting = Input.is_action_pressed("sprint")
	var wanted = null
	var c = $FloorRay.get_collider()
	if c:
		if c.is_in_group("wood"):
			wanted = $WoodSteps
		elif c.is_in_group("grass"):
			wanted = $GrassSteps
	if wanted != current_step:
		_stop_steps()
		current_step = wanted
	if current_step == $WoodSteps:
		current_step.pitch_scale = 1.3 if sprinting else 1.0
		if not current_step.playing:
			current_step.play()
	elif current_step == $GrassSteps:
		step_timer -= delta
		if step_timer <= 0.0:
			step_timer = 0.3 if sprinting else 0.5
			$GrassSteps.pitch_scale = 1.3 if sprinting else 1.0
			$GrassSteps.play()
func _stop_steps():
	$WoodSteps.stop()
	$GrassSteps.stop()
	current_step = null
