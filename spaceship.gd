# THE MAGIC CODE:
extends Node3D

# rotation position
var ass_orientation: Quaternion = Quaternion.IDENTITY
var ass_velocity: Vector3 = Vector3.ZERO

var ass_speed: float = 2.0

func _process(delta):
	var accel = Vector3.ZERO
	
	if Input.is_key_pressed(KEY_Q):
		accel += Vector3.FORWARD * ass_speed * 40
	if Input.is_key_pressed(KEY_E):
		accel += Vector3.FORWARD * -ass_speed * 40
		
	if Input.is_key_pressed(KEY_A):
		accel += Vector3.UP * -ass_speed
	if Input.is_key_pressed(KEY_D):
		accel += Vector3.UP * ass_speed
	if Input.is_key_pressed(KEY_W):
		accel += Vector3.RIGHT * ass_speed
	if Input.is_key_pressed(KEY_S):
		accel += Vector3.RIGHT * -ass_speed
		
	# print(ass_orientation)
	
	ass_velocity += accel * delta
	
	# Notable difference: We need a "pure quaternion" here
	# with no scalar component
	var poop = 0.5 * ass_velocity * delta
	var rot_del = Quaternion(poop.x, poop.y, poop.z, 0).exp()
	
	ass_orientation = rot_del * ass_orientation
	ass_orientation = ass_orientation.normalized()
	# ass_orientation = ass_orientation.normalized()

	# transform.basis = Basis(quaternion * Quaternion.from_euler(poopy))
	# transform.basis = Basis(ass_velocity)

	quaternion = ass_orientation
