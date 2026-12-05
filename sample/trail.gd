extends Node2D
## Standalone example of a slope-aware throttle and brake.

const FINISH := 3240.0
const PIXELS_PER_METER := 12.0
const ENGINE_FORCE := 255.0
const GRAVITY := 285.0
const BRAKE_FORCE := 610.0
const MAX_SPEED := 230.0
const SKY := Color("#283f50")
const RIDGE := Color("#3b5b63")
const FAR_RIDGE := Color("#547477")
const GROUND := Color("#16312f")
const TRACK := Color("#b69160")
const ACCENT := Color("#fac26d")
const TEXT := Color("#f6eddc")

var trail_x := 0.0
var speed := 0.0
var finished := false


func _ready() -> void:
	bind_keys(&"throttle", [KEY_RIGHT, KEY_UP, KEY_D])
	bind_keys(&"brake", [KEY_LEFT, KEY_DOWN, KEY_A])


func bind_keys(action: StringName, keys: Array[Key]) -> void:
	if InputMap.has_action(action):
		return
	InputMap.add_action(action)
	for key in keys:
		var event := InputEventKey.new()
		event.physical_keycode = key
		InputMap.action_add_event(action, event)


func _physics_process(delta: float) -> void:
	if not finished:
		var throttle := Input.get_action_strength(&"throttle")
		var brake := Input.get_action_strength(&"brake")
		var grade := angle_at(trail_x)
		# Downhill grades are positive in Godot's downward-positive 2D coordinates.
		var acceleration := throttle * ENGINE_FORCE + sin(grade) * GRAVITY - speed * 0.72
		speed = clampf(speed + acceleration * delta, -MAX_SPEED * 0.6, MAX_SPEED)
		speed = move_toward(speed, 0.0, brake * BRAKE_FORCE * delta)
		trail_x = clampf(trail_x + speed * delta, 0.0, FINISH)
		if trail_x <= 0.0 or trail_x >= FINISH:
			speed = 0.0
			finished = trail_x >= FINISH
	queue_redraw()


func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_R:
		trail_x = 0.0
		speed = 0.0
		finished = false


func height_at(x: float) -> float:
	var hills := sin(x / 210.0) * 51.0 + sin(x / 78.0 - 0.8) * 24.0
	return 398.0 - hills * smoothstep(0.0, 300.0, x)


func angle_at(x: float) -> float:
	return atan2(height_at(x + 16.0) - height_at(x - 16.0), 32.0)


func _draw() -> void:
	var view := get_viewport_rect().size
	var car_x := view.x * 0.31
	var scroll := trail_x - car_x
	draw_rect(Rect2(Vector2.ZERO, view), SKY)
	draw_circle(Vector2(view.x * 0.79, view.y * 0.37), 35.0, Color("#f4be82"))
	draw_ridge(view, scroll * 0.16, 285.0, FAR_RIDGE)
	draw_ridge(view, scroll * 0.35, 328.0, RIDGE)
	draw_trail(view, scroll)
	draw_car(Vector2(car_x, height_at(trail_x) - 19.0), angle_at(trail_x))
	draw_hud(view)


func draw_ridge(view: Vector2, scroll: float, baseline: float, color: Color) -> void:
	var peaks := PackedVector2Array()
	for x in range(0, int(view.x) + 31, 30):
		var world := float(x) + scroll
		var y := baseline + sin(world / 65.0) * 15.0 + sin(world / 134.0) * 21.0
		peaks.append(Vector2(float(x), y))
	peaks.append(Vector2(view.x + 30.0, view.y))
	peaks.append(Vector2(0.0, view.y))
	draw_colored_polygon(peaks, color)


func draw_trail(view: Vector2, scroll: float) -> void:
	var edge := PackedVector2Array()
	for x in range(0, int(view.x) + 13, 12):
		edge.append(Vector2(float(x), height_at(float(x) + scroll)))
	var land := edge.duplicate()
	land.append(Vector2(view.x + 12.0, view.y))
	land.append(Vector2(0.0, view.y))
	draw_colored_polygon(land, GROUND)
	draw_polyline(edge, TRACK, 5.0, true)

	var finish_x := FINISH - scroll
	if finish_x >= 0.0 and finish_x <= view.x:
		var foot := Vector2(finish_x, height_at(FINISH))
		var top := foot - Vector2(0.0, 76.0)
		draw_line(foot, top, TEXT, 3.0, true)
		draw_colored_polygon(
			PackedVector2Array([top, top + Vector2(30, 8), top + Vector2(0, 17)]),
			ACCENT
		)


func draw_car(position: Vector2, angle: float) -> void:
	draw_set_transform(position, angle)
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-36, 5), Vector2(-36, -14), Vector2(-20, -14),
			Vector2(-12, -28), Vector2(11, -28), Vector2(22, -14),
			Vector2(34, -11), Vector2(38, 5)
		]),
		ACCENT
	)
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-13, -15), Vector2(-8, -24), Vector2(9, -24), Vector2(16, -15)
		]),
		SKY
	)
	draw_rect(Rect2(29, -8, 8, 4), TEXT)
	for axle in [-23.0, 22.0]:
		var center := Vector2(axle, 7.0)
		draw_circle(center, 13.0, Color("#101b22"), true, -1.0, true)
		draw_circle(center, 6.0, Color("#93aaa4"), true, -1.0, true)
		var spoke := Vector2.RIGHT.rotated(trail_x / 13.0) * 5.0
		draw_line(center - spoke, center + spoke, SKY, 2.0, true)
	draw_set_transform(Vector2.ZERO)


func draw_hud(view: Vector2) -> void:
	var font := ThemeDB.fallback_font
	draw_rect(Rect2(0.0, 0.0, view.x, 85.0), Color("#15262f"))
	draw_string(font, Vector2(28, 37), "HILL RIDER", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, TEXT)
	draw_string(font, Vector2(29, 61), "GODOT DRIVING SAMPLE", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, ACCENT)
	var distance := "%d / %d m" % [
		int(trail_x / PIXELS_PER_METER), int(FINISH / PIXELS_PER_METER)
	]
	draw_string(font, Vector2(view.x - 243.0, 36.0), distance,
		HORIZONTAL_ALIGNMENT_RIGHT, 215.0, 23, TEXT)
	draw_rect(Rect2(view.x - 173.0, 54.0, 145.0, 5.0), Color("#3b5560"))
	draw_rect(Rect2(view.x - 173.0, 54.0, 145.0 * trail_x / FINISH, 5.0), ACCENT)

	var prompt := "RIGHT / UP / D   Throttle      LEFT / DOWN / A   Brake      R  Restart"
	if finished:
		prompt = "Trail complete! Press R to ride again."
	var prompt_width := font.get_string_size(prompt, HORIZONTAL_ALIGNMENT_LEFT, -1.0, 17).x
	draw_string(font, Vector2((view.x - prompt_width) * 0.5, view.y - 29.0), prompt,
		HORIZONTAL_ALIGNMENT_LEFT, -1.0, 17, TEXT)
