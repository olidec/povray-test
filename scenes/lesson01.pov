// ============================================================
//  lesson01.pov
//  Vectors in the Real World — Lesson 1: Reading the Scene
//
//  A first scene: three spheres on a ground plane.
//  Every number is either a vector <x, y, z>
//  or a scalar (a radius, a brightness value).
//
//  Render:  Cmd+Shift+B (macOS)  /  F9 (Windows)
// ============================================================


// ── Camera ───────────────────────────────────────────────────
//
//  location  — the point in space where the camera sits.
//  look_at   — the point the camera points toward.
//
//  The direction of the central ray is (look_at - location).
//  Work out that vector before you render.
//
//  EXERCISE G — Move the camera
//  Try location <0, 8, -6>, then <6, 2, -6>, then <0, 2, 6>.
//  What changes in the image each time?

camera {
  location  <0, 2, -6>
  look_at   <0, 0,  0>
}


// ── Light source ─────────────────────────────────────────────
//
//  A single white point light at <4, 8, -3>.
//  The color <1, 1, 1> means full red + green + blue = white.
//
//  EXERCISE A — Move the light
//  Change the x-component from 4 to -4.
//  Before rendering: which side does the shadow fall on?
//
//  EXERCISE F — Color the light / add a second light
//  Change <1, 1, 1> to something else.
//  Then try duplicating this whole block to add a second light.

light_source {
  <4, 8, -3>
  color rgb <1, 1, 1>
}


// ── Ground plane ─────────────────────────────────────────────
//
//  Syntax:  plane { <normal>, d }
//  Defines the plane  n . r = d.
//  Here normal = <0,1,0> (straight up), d = -1, so the plane is y = -1.
//
//  EXERCISE D — Tilt the floor
//  Change  y  to  <1, 2, 0>.  What orientation does this give the plane?

plane {
  y, -1
  pigment { color rgb <0.85, 0.82, 0.75> }
  finish  { diffuse 0.8  ambient 0.05 }
}


// ── Sphere 1 — blue ──────────────────────────────────────────
//
//  Center at <0, 0, 0>, radius 1.
//  Color <red, green, blue> with each value between 0 and 1.
//
//  EXERCISE B — What color is that?
//  Try changing the rgb values. Predict the color before rendering.
//
//  EXERCISE C — Closer or farther?
//  Move the center to <0, 0, 3>.
//  Compute the distance to the camera at <0, 2, -6>.
//  Which sphere is now closer?

sphere {
  <0, 0, 0>, 1
  pigment { color rgb <0.2, 0.4, 0.9> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Sphere 2 — red ───────────────────────────────────────────
//
//  Center at <2.2, -0.3, 1>, radius 0.7.
//  The negative y puts the center below the origin, so the sphere
//  sits lower — it appears to rest on the floor.
//
//  EXERCISE B — change this sphere's color too.
//  EXERCISE C — compute the distance from this center to the camera.

sphere {
  <2.2, -0.3, 1>, 0.7
  pigment { color rgb <0.9, 0.2, 0.15> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Sphere 3 — mirror ────────────────────────────────────────
//
//  High reflection, low diffuse: acts like a metal mirror.
//  The reflection formula is:  r = d - 2(d . n) n
//  where d is the incoming ray direction and n is the surface normal.
//
//  EXERCISE E — The mirror sphere
//  Try reflection 0.0, then 1.0, then change the pigment color.
//  What kind of mirror do you get with <0.9, 0.3, 0.3>?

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
