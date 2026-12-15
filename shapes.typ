#let POLYGON = (size: 0.55em, spacing: 0.65em)

// Return a scaling factor based on the number of sides of a shape
// so that every shape has a similar size.
#let calculate_polygon_scale(vertices) = {
  if vertices == 3 { 1.15 } else if vertices == 4 { 1.2 } else if vertices >= 20 { 0.9 } else { 1.0 }
}

// Add a checkbox/check-polygon to the top-right corner of the cell.
#let add_check_poly(slot, vertices) = {
  place(
    top + right,
    dx: slot * -POLYGON.spacing,
    polygon.regular(fill: none, vertices: vertices, size: calculate_polygon_scale(vertices) * POLYGON.size),
  )
}
