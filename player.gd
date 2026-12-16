extends CharacterBody3D

@export var move_speed: float = 6.0
@export var gravity: float = 18.0
var camera_pivot: Node3D

func _ready() -> void:
    var visual := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.42
    capsule.height = 1.8
    visual.mesh = capsule
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.38, 0.78)
    visual.material_override = material
    visual.position.y = 0.9
    add_child(visual)

    var collision := CollisionShape3D.new()
    var shape := CapsuleShape3D.new()
    shape.radius = 0.42
    shape.height = 1.8
    collision.shape = shape
    collision.position.y = 0.9
    add_child(collision)

    camera_pivot = Node3D.new()
    camera_pivot.position.y = 1.5
    add_child(camera_pivot)
    var camera := Camera3D.new()
    camera.position = Vector3(0, 3.2, 7.5)
    camera.rotation_degrees.x = -17
    camera.current = true
    camera_pivot.add_child(camera)

func _physics_process(delta: float) -> void:
    var input_vector := Vector2(
        Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
        Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
    )
    var direction := Vector3(input_vector.x, 0, input_vector.y).normalized()
    if direction.length() > 0.05:
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed
        rotation.y = atan2(-direction.x, -direction.z)
    else:
        velocity.x = move_toward(velocity.x, 0.0, move_speed * 5.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, move_speed * 5.0 * delta)

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0
    move_and_slide()
