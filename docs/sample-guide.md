# Godot driving sample

The sample is a 270 m keyboard-controlled trail. Ease off the throttle on a descent, use the brake to slow down, and press **R** to reset the run.

## Project files

| File | Purpose |
| --- | --- |
| [project.godot](../sample/project.godot) | Sets the main scene, viewport size, and Compatibility renderer. |
| [trail.tscn](../sample/trail.tscn) | Loads the `Trail` scene. |
| [trail.gd](../sample/trail.gd) | Handles input, movement, terrain drawing, and the distance display. |

## How the trail works

- `height_at()` combines two sine waves for broad hills and shorter bumps. A smooth transition gives the car a flat starting area.
- `angle_at()` samples the terrain on either side of the car. Gravity slows the car uphill and speeds it up downhill.
- `_physics_process()` applies throttle, drag, and braking before advancing the car. Crossing the finish point stops the run.

To experiment, change `ENGINE_FORCE` or `BRAKE_FORCE` in [trail.gd](../sample/trail.gd). Run the same hill before and after changing one value to see how it affects the car.
