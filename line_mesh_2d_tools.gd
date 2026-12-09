extends Line2D

@export var point_offset : Vector3 = Vector3.ZERO
@export var MaxWidth : float = .35

func display_donut(center : Vector3, inner_radius : float, max_points : int = 18):
	var points : PackedVector3Array = []
	var ang = 2 * PI / (max_points)

	points.clear()

	var p = Vector3.FORWARD * (inner_radius + MaxWidth / 2)
	for i in range(max_points):
		points.append(center + p + point_offset)
		p = p.rotated(Vector3.UP, ang)
	