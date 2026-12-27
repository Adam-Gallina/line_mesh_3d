extends Line2D
class_name RenderedLine2D

func display_donut(inner_radius : float, max_points : int = 18):
	var ang = 2 * PI / (max_points)
	
	clear_points()

	var p : Vector2 = Vector2.RIGHT * (inner_radius + width / 2)
	for i in range(max_points):
		add_point(p)
		p = p.rotated(ang)

## start_ang and end_ang in degrees
func display_arc(inner_radius:float, start_ang:float, end_ang:float, max_points:int = 18):
	clear_points()

	var ang = deg_to_rad(end_ang - start_ang) / (max_points-1)

	var p = Vector2.RIGHT * (inner_radius + width / 2)
	p = p.rotated(deg_to_rad(start_ang))
	for i in range(max_points):
		add_point(p)
		p = p.rotated(ang)
