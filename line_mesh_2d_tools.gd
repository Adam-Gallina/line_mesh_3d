extends Line2D

@export var MaxWidth : float = .35

func display_donut(inner_radius : float, max_points : int = 18):
	var ang = 2 * PI / (max_points)
	
	clear_points()

	var p : Vector2 = Vector2.UP * (inner_radius + MaxWidth / 2)
	for i in range(max_points):
		add_point(p)
		p = p.rotated(ang)
	