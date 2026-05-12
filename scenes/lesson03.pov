// ============================================================
//  lesson03.pov
//  Vectors in the Real World — Lesson 3: Surface and Light
//
//  Render:  Cmd+Shift+B (macOS)  /  F9 (Windows)
//
//  This scene demonstrates the three parts of a texture:
//    pigment  — color or pattern
//    normal   — fake surface bumps
//    finish   — how light reflects off the material
//
//  Every object here uses a different material. Read through
//  the comments, then start changing things.
// ============================================================

// Include files give you named textures, colors, and materials.
// Remove the // to activate an include and use its contents.
// #include "textures.inc"   // White_Marble, Jade, Cherry_Wood, ...
// #include "metals.inc"     // T_Copper_1A, T_Silver_1A, ...
// #include "stones.inc"     // T_Stone1 ... T_Stone44
// #include "woods.inc"      // T_Wood1 ... T_Wood35


// ── Camera ───────────────────────────────────────────────────

camera {
  location  <0, 3, -8>
  look_at   <0, 0, 0>
}


// ── Lights ───────────────────────────────────────────────────
//
//  Two lights: a warm main light and a cool fill light.
//  Try switching one off (comment it out) or changing the colors.

light_source {
  <6, 10, -4>
  color rgb <1.0, 0.95, 0.85>    // warm sunlight
}

light_source {
  <-5, 4, -2>
  color rgb <0.3, 0.4, 0.6>     // cool blue fill — softens shadows
}


// ── Ground plane — checkered marble ──────────────────────────
//
//  The floor uses a checker pigment and a slight reflection
//  to make it look like polished stone tiles.
//
//  EXERCISE B — change the pigment to a marble pattern.
//  EXERCISE C — add  normal { ripples 0.4  scale 0.5 }  for water.

plane {
  y, -1
  texture {
    pigment {
      checker
      color rgb <0.85, 0.82, 0.76>
      color rgb <0.50, 0.47, 0.42>
      scale 1.2
    }
    finish {
      diffuse    0.7
      ambient    0.05
      reflection 0.15
      specular   0.2
      roughness  0.05
    }
  }
}


// ── Sphere 1 — matte clay ────────────────────────────────────
//
//  High diffuse, no specular, no reflection.
//  The bumps normal makes it look like unglazed ceramic.
//
//  EXERCISE A — try finish { diffuse 0.9  specular 0  ambient 0.1 }
//  Compare to the other spheres: what is missing?

sphere {
  <-2.2, 0, 0.5>, 1
  texture {
    pigment { color rgb <0.75, 0.45, 0.25> }
    normal  { bumps 0.6  scale 0.15 }
    finish  {
      diffuse  0.85
      ambient  0.05
      specular 0.0
    }
  }
}


// ── Sphere 2 — polished plastic ──────────────────────────────
//
//  Medium diffuse, strong tight specular highlight.
//  roughness controls the size of the highlight spot.
//
//  EXERCISE A — try roughness 0.5 (large soft highlight)
//  then roughness 0.001 (tiny metallic spot). See the difference?

sphere {
  <0, 0, 0>, 1
  texture {
    pigment { color rgb <0.15, 0.5, 0.2> }
    finish  {
      diffuse   0.6
      ambient   0.05
      specular  0.9
      roughness 0.015
    }
  }
}


// ── Sphere 3 — brushed metal ─────────────────────────────────
//
//  Low diffuse, high specular, partial reflection.
//  The dents normal gives it a hammered metal texture.

sphere {
  <2.2, 0, 0.5>, 1
  texture {
    pigment { color rgb <0.7, 0.65, 0.55> }
    normal  { dents 0.5  scale 0.08 }
    finish  {
      diffuse    0.35
      ambient    0.05
      specular   1.0
      roughness  0.004
      reflection 0.4
    }
  }
}


// ── Sphere 4 — marble (small, elevated) ──────────────────────
//
//  Marble pigment with a gloss coat (layered texture).
//  The second texture layer uses rgbt — the t is transmit (transparency).
//  transmit 1.0 means the pigment is invisible; only the finish shows.
//
//  EXERCISE D — try changing the transmit value to 0.5 or 0.0.

sphere {
  <0, 0.6, -2.5>, 0.7
  texture {
    pigment {
      marble
      color_map {
        [0.0   color rgb <0.92, 0.90, 0.88>]
        [0.35  color rgb <0.60, 0.52, 0.50>]
        [0.65  color rgb <0.25, 0.20, 0.18>]
        [1.0   color rgb <0.92, 0.90, 0.88>]
      }
      scale     1.4
      turbulence 0.7
    }
    finish { diffuse 0.75  ambient 0.05 }
  }
  texture {
    pigment { color rgbt <1, 1, 1, 1.0> }
    finish  {
      specular   1.0
      roughness  0.003
      reflection 0.25
    }
  }
}
