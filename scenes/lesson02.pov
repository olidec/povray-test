// ============================================================
//  lesson02.pov
//  Vectors in the Real World — Lesson 2: Everything Moves
//
//  Render a single frame:   Cmd+Shift+B (macOS)  /  F9 (Windows)
//  Render the animation:    use lesson02.ini
//
//  Key formulas used here:
//    Linear interpolation:   p(t) = (1 - clock)*A + clock*B
//    Circular orbit:         p(t) = <R*cos(2*pi*t), h, R*sin(2*pi*t)>
//
//  The camera, floor, blue sphere, and mirror sphere are stationary.
//  The light and the red sphere move with clock.
// ============================================================


// ── Declared constants ───────────────────────────────────────
//
//  Naming these makes the math explicit and easy to change.
//
//  EXERCISE C — Change the red sphere's path
//  Edit SphereA and SphereB to alter the direction of travel.
//
//  EXERCISE B — Change the orbit radius
//  Edit LightR. Try 1, 5, 20. What changes about the shadows?

#declare SphereA = <-2.5,  0,  0>;   // red sphere start position
#declare SphereB = < 2.5,  0,  0>;   // red sphere end position

#declare LightR  = 5;                 // light orbit radius
#declare LightH  = 8;                 // light orbit height (y)


// ── Camera (stationary) ──────────────────────────────────────
//
//  Identical to lesson01.pov — keeping the viewpoint fixed
//  isolates the effect of object motion.
//
//  EXERCISE F — Move the camera with clock
//  Try:  location  <3*cos(2*pi*clock), 2, 3*sin(2*pi*clock)>
//  with  look_at   <0, 0, 0>  unchanged.

camera {
  location  <0, 2, -6>
  look_at   <0, 0,  0>
}


// ── Light source — circular orbit ────────────────────────────
//
//  Position at time t:
//    L(t) = <LightR * cos(2*pi*t),  LightH,  LightR * sin(2*pi*t)>
//
//  At clock=0   the light is at <5, 8, 0>  — to the right.
//  At clock=0.25 it is at <0, 8, 5>  — behind the scene.
//  At clock=0.5  it is at <-5, 8, 0> — to the left.
//
//  EXERCISE A — Track the light
//  At what clock value is the light directly in front of the scene (z < 0)?
//  At what value is it directly behind (z > 0)?

light_source {
  <LightR*cos(2*pi*clock), LightH, LightR*sin(2*pi*clock)>
  color rgb <1, 1, 1>
}


// ── Ground plane (stationary) ────────────────────────────────

plane {
  y, -1
  pigment { color rgb <0.85, 0.82, 0.75> }
  finish  { diffuse 0.8  ambient 0.05 }
}


// ── Blue sphere (stationary) ─────────────────────────────────
//
//  Fixed at the origin — a reference against which to compare
//  the motion of the light and the red sphere.
//
//  EXERCISE D — Give the blue sphere a circular orbit
//  Replace <0, 0, 0> with a position that moves with clock.

sphere {
  <0, 0, 0>, 1
  pigment { color rgb <0.2, 0.4, 0.9> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Red sphere — linear interpolation (SphereA → SphereB) ────
//
//  Position at time t:
//    p(t) = (1 - t)*SphereA + t*SphereB
//
//  At clock=0 the sphere is at SphereA = <-2.5, 0, 0>.
//  At clock=1 it is at SphereB = <2.5, 0, 0>.
//  The midpoint (clock=0.5) is at <0, 0, 0> — the blue sphere's
//  position — so the red sphere passes behind it halfway through.
//
//  EXERCISE E — Bouncing
//  Change the y-component to  abs(sin(3*pi*clock)) * 2
//  to make the sphere bounce while it travels.

sphere {
  (1 - clock)*SphereA + clock*SphereB,   0.7
  pigment { color rgb <0.9, 0.2, 0.15> }
  finish  { diffuse 0.7  ambient 0.05  specular 0.3 }
}


// ── Mirror sphere (stationary) ────────────────────────────────
//
//  Even though this sphere does not move, the reflections inside it
//  change every frame because the light and red sphere move.
//
//  Question: why do the reflections change if the mirror doesn't?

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
