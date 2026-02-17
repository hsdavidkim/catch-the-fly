extends Area2D

# how fast the fly moves
@export var move_speed: float = 150.0

# how often it changes direction
@export var direction_change_interval: float = 1.5

var screen_size: Vector2
var direction: Vector2
var timer: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	pick_new_direction()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * move_speed * delta;
	
	if position.x < 0 or position.x > screen_size.x:
		direction.x = -direction.x
	if position.y < 0 or position.y > screen_size.y:
		direction.y = -direction.y
		
	timer += delta
	if timer >= direction_change_interval:
		timer = 0.0
		pick_new_direction()

func pick_new_direction() -> void:
	var angle = randf() * TAU # TAU = 2*PI
	direction = Vector2(cos(angle), sin(angle))
