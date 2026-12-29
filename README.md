# Aircraft Simulation

Flight simulator in Java and OpenGL. The aircraft is a rigid body made of eight parts. Lift, drag and the resulting moments are calculated for each part in every frame, so the aircraft turns, climbs and stalls because of the forces and not because of scripted movement.

## Start

Needs a JDK (8 or newer) and a graphics driver with OpenGL 3.2. Libraries are in `lib/`.

```bash
git clone https://github.com/BaselAlbadish/Aircraft-Simulation
cd Aircraft-Simulation
./run.sh        # Linux
run.bat         # Windows
```

The aircraft model is large, so loading takes a few seconds. macOS is not supported because the native LWJGL files for it are not included.

## Controls

| Key | |
|---|---|
| `A` / `Z` | more / less thrust |
| `J` / `U` | pitch up / down |
| `←` / `→` | roll |
| `X` / `C` | rudder left / right |
| `F` (hold) | landing flaps |
| Left mouse button and drag | camera around the aircraft |
| Right mouse button and drag | camera up and down |
| Mouse wheel | zoom |

The panel on the right shows position, rotation, velocity, thrust, total force and angles of attack. Gravity and air density can be changed there during the flight.

## Physics

| Part | Mass (slug) | Area (ft²) | Control surface |
|---|--:|--:|---|
| Outer wings (2) | 6.56 each | 31.2 each | ailerons |
| Inner wings (2) | 7.31 each | 36.4 each | flaps |
| Tailplanes (2) | 2.62 each | 10.8 each | elevators |
| Fin | 2.93 | 12.0 | rudder |
| Fuselage | 31.8 | 84.0 | only drag |

On every frame:

1. The local air velocity of a part is $v + \omega \times r$, so the outer wing moves faster in a roll than the inner wing.
2. The angle of attack follows from this velocity and the normal vector of the part.
3. Lift and drag coefficients are interpolated from tables for angles between −8° and 24°, with separate values for a raised and lowered flap.
4. The force is $\frac{1}{2} \rho v^2 A \, C$, and its moment about the center of gravity is $r \times F$.
5. Thrust and weight are added. The sums give the linear and angular acceleration, with the full inertia tensor.
6. The orientation is stored as a quaternion.

If a wing part has no lift left, the simulator reports a stall.

## Code

```
src/entitites/      Airplane (flight model and input), AirplaneElement, Camera
src/Physics/        vector, 3x3 matrix, quaternion
src/renderEngine/   window, OBJ and texture loading, renderers
src/Terrain/        terrain from smoothed noise
src/skybox/  src/shaders/
src/gui/            panel (Nifty GUI)
res/                models, textures, main.xml
```

## Simplifications

- The default gravity is 3.174 ft/s², a tenth of the real value. This makes the aircraft easier to control. The slider goes up to 50.
- The angular velocity is not carried over to the next step, which works like strong damping.
- There is no landing gear. The aircraft is kept above height zero.
- No wind and no change of air density with height.

## References

- The flight model and its data (part masses, areas, coefficient tables) follow the aircraft example in *Physics for Game Developers* by David M. Bourg.
- [LWJGL 2](http://legacy.lwjgl.org/) and [Nifty GUI](https://github.com/nifty-gui/nifty-gui)
