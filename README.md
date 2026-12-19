# Space Hopper

A small physics puzzle about hopping between planets. You are a ball adrift in space: drag back, let go, and use planetary gravity to reach the goal.

**Play it:** [https://mysticbot32.itch.io/space-hopper]

## How to play

- Press anywhere, drag, and release. The ball hops in the **opposite** direction of the drag.
- Drag length sets hop power (capped), and the chevrons preview it.
- Planets pull the ball toward their centers with constant strength inside a circular zone. Pulls from several planets add up.
- Touch the goal planet to complete the level.
- If you drift too far from where you started, the level restarts.

## Controls

| Input | Action |
| --- | --- |
| Mouse press + drag | Aim |
| Mouse release | Hop |
| Space / Enter | Continue (level complete screen) |

## What's inside

- Slingshot hop with an aim indicator that grows from one to four chevrons
- Planets built from exported shapes (rectangles or a polygon), each with matching collision, slow rotation and a size-scaled gravity pull
- A goal planet (an inherited scene) that fires rings of particles when touched
- A screen-space star field: a particle system on a `CanvasLayer` that drifts, fades in and out, and never gets left behind
- A custom camera: a predictive follow (velocity-projected spring toward the ball) plus a breathing zoom that pushes in when you win
- A level complete screen between levels; each level is a scene linked by an exported `next_level`

## Built with

- Godot 4.7.1 , GDScript
- Exported for the web

## Run it locally

1. Open the project in Godot 4.7.1
2. Press F5.

## Known limitations

- Only 2 levels.
- Parts of the camera model are not implemented: the rotation accumulator, the offset helper, the random-offset timer, and the separate sequence camera. The follow and the range controller are.
- The camera trails fast hops by design, so the ball can briefly leave the screen edge.
