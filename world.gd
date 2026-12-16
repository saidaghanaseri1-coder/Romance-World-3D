extends Node3D

const PLAYER_SCENE_SCRIPT = preload("res://scripts/player.gd")

func _ready() -> void:
    _make_environment()
    _make_ground()
    _make_roads()
    _make_city()
    _make_player()
    _make_hud()

func _make_environment() -> void:
    var env := WorldEnvironment.new()
    var resource := Environment.new()
    resource.background_mode = Environment.BG_SKY
    resource.sky = Sky.new()
    resource.sky.sky_material = ProceduralSkyMaterial.new()
    resource.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    resource.ambient_light_color = Color(0.72, 0.78, 0.9)
    resource.ambient_light_energy = 0.8
    env.environment = resource
    add_child(env)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -30, 0)
    sun.light_energy = 1.2
    add_child(sun)

func _box(parent: Node3D, name: String, pos: Vector3, size: Vector3, color: Color) -> void:
    var body := StaticBody3D.new()
    body.name = name
    body.position = pos
    var mesh_instance := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mesh_instance.material_override = mat
    body.add_child(mesh_instance)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = size
    collision.shape = shape
    body.add_child(collision)
    parent.add_child(body)

func _make_ground() -> void:
    _box(self, "Ground", Vector3(0, -0.3, 0), Vector3(180, 0.5, 180), Color(0.24, 0.42, 0.25))

func _make_roads() -> void:
    _box(self, "MainRoad", Vector3(0, -0.02, 0), Vector3(13, 0.12, 180), Color(0.12, 0.13, 0.15))
    _box(self, "CrossRoad", Vector3(0, 0.0, 0), Vector3(180, 0.13, 13), Color(0.12, 0.13, 0.15))
    for i in range(-8, 9):
        _box(self, "RoadMark", Vector3(0, 0.08, i * 10), Vector3(0.25, 0.03, 4), Color(0.95, 0.88, 0.55))

func _make_city() -> void:
    var colors = [Color(0.72,0.62,0.5), Color(0.55,0.66,0.75), Color(0.75,0.72,0.62), Color(0.62,0.68,0.58)]
    for x in [-35, -22, 22, 35]:
        for z in [-35, -18, 18, 35]:
            var height := 8.0 + float(abs(x + z)) * 0.16
            var color: Color = colors[randi() % colors.size()]
            _box(self, "CityBuilding", Vector3(x, height / 2.0, z), Vector3(9, height, 10), color)

func _make_player() -> void:
    var player := CharacterBody3D.new()
    player.name = "Player"
    player.set_script(PLAYER_SCENE_SCRIPT)
    player.position = Vector3(3, 1, 3)
    add_child(player)

func _make_hud() -> void:
    var layer := CanvasLayer.new()
    var label := Label.new()
    label.text = "ROMANCE WORLD 3D  |  Explore the city"
    label.position = Vector2(24, 20)
    label.add_theme_font_size_override("font_size", 22)
    layer.add_child(label)
    var hint := Label.new()
    hint.text = "WASD / Arrow keys to move • Touch controls coming in the next build"
    hint.position = Vector2(24, 55)
    hint.add_theme_font_size_override("font_size", 16)
    layer.add_child(hint)
    add_child(layer)
