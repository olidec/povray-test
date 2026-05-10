// ============================================================
//  lesson01.pov
//  Vectors in the Real World — Lesson 1
//
//  A first scene: three spheres on a ground plane.
//  Every number you see is either a vector <x, y, z>
//  or a scalar (radius, brightness, ...).
//
//  Render with Ctrl+Shift+B (Windows) / Cmd+Shift+B (macOS).
// ============================================================


// ── Camera ───────────────────────────────────────────────────
//
//  The camera is defined by two vectors:
//    location  — the point in space where the camera sits
//    look_at   — the point the camera points toward
//
//  The direction of the central ray is (look_at - location).
//  Try to work out what that direction vector is before rendering.

camera {
  location  <0, 2, -6>
  look_at   <0, 0,  0>
}


// ── Light source ─────────────────────────────────────────────
//
//  A single white point light at position <4, 8, -3>.
//
//  EXERCISE A — Move the light
//  Change the x-component from 4 to -4.
//  Before rendering: which side will the shadow fall on?
//  After rendering: was your prediction correct?

light_source {
  <4, 8, -3>
  color rgb <1, 1, 1>
}


// ── Ground plane ─────────────────────────────────────────────
//
//  Syntax:  plane { <normal vector>, d }
//  This defines the plane  n⃗ · r⃗ = d.
//
//  Here: normal = y-axis = <0,1,0>, d = -1.
//  So the plane is:  y = -1.
//
//  EXERCISE B — Tilt the floor
//  Change the normal from  y  to  <0.3, 1, 0>  (not a unit vector
//  — POV-Ray normalises it for you).
//  What do you expect to happen?

plane {
  y, -1
  pigment { color rgb <0.85, 0.82, 0.75> }
  finish  { diffuse 0.8  ambient 0.05 }
}


// ── Sphere 1 — blue, centre of scene ─────────────────────────
//
//  Syntax:  sphere { <centre>, radius }
//  This sphere is the set of all points at distance 1 from (0,0,0).
//
//  The colour is given as an RGB vector: <red, green, blue>
//  where each component is between 0 and 1.
//
//  EXERCISE C — Move the blue sphere
//  Change the centre from <0, 0, 0> to <0, 0, 3>.
//  Compute the distance from the new centre to the camera at <0,2,-6>.
//  Then do the same for the red sphere below.
//  Which sphere is now closer to the camera?

sphere {
  <0, 0, 0>, 1
  pigment { color rgb <0.2, 0.4, 0.9> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Sphere 2 — red, offset to the right ──────────────────────
//
//  Centre at <2.2, -0.3, 1>, radius 0.7.
//  Note that the y-coordinate (-0.3) places the centre below the
//  origin, so this sphere sits lower and appears to rest on the floor.
//
//  EXERCISE D — Compute the shadow direction
//  The shadow of this sphere is cast by the light at <4, 8, -3>.
//  The vector from the sphere centre to the light source is:
//    L - C  =  <4, 8, -3> - <2.2, -0.3, 1>
//  Compute this. In which direction does the shadow fall?

sphere {
  <2.2, -0.3, 1>, 0.7
  pigment { color rgb <0.9, 0.2, 0.15> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Sphere 3 — mirror ────────────────────────────────────────
//
//  This sphere has a very high reflection value and low diffuse,
//  making it act like a metal mirror.
//
//  The reflection formula is:  r⃗ = d⃗ - 2(d⃗ · n⃗) n⃗
//  where d⃗ is the incoming ray direction and n⃗ is the surface normal.
//  At any point on a sphere, the normal points directly away from
//  the centre — it is the unit vector (P - C) / |P - C|.
//
//  EXERCISE E — Predict the reflection
//  The mirror sphere is at <-2, 0.2, 0.5>.
//  Look at the rendered image: which objects can you see reflected
//  in it, and roughly where do their reflections appear?
//  Can you explain the positions using the reflection formula?

sphere {
  <-2, 0.2, 0.5>, 0.9
  pigment { color rgb <0.9, 0.9, 0.9> }
  finish  {
    diffuse    0.1
    ambient    0.05
    reflection 0.85
    specular   0.8
  }
}
