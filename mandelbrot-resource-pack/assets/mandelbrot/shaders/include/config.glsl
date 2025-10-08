const float Z_INDICATOR_RADIUS = 0.0025;
const vec4 Z_INDICATOR_COLOR = vec4(0.0, .8, .8, 1.0);

const float E_INDICATOR_RADIUS = 0.0025;
const vec4 E_INDICATOR_COLOR = vec4(1.0, 0.0, 0.0, 1.0);

const float SPRING_SCALE = 1.0;

const float REGULAR_MOVE_SPEED = 0.6;
const float REGULAR_VELOCITY_LERP = 5.0;

const float JULIA_MOVE_SPEED = 0.3;
const float JULIA_VELOCITY_LERP = 10.0;

const float EXPONENT_MOVE_SPEED = JULIA_MOVE_SPEED;
const float EXPONENT_VELOCITY_LERP = JULIA_VELOCITY_LERP;

const float ROTATE_SPEED = 0.2;
const float ROTATIONAL_VELOCITY_LERP = 10.0;

const float ZOOM_SPEED = -2.0;

const bool MOVE_ON_LOCAL_AXES = true;

const bool CLAMP_ROTATION = false;

const Vec6 ANIMATE_POSITION = VEC6_ZERO;
//const Vec6 ANIMATE_POSITION = Vec6(0.001, 0.001, 0.0, 0.0, 0.001, 0.001);
//const Vec6 ANIMATE_POSITION = Vec6(0.001, 0.0, 0.0, 0.0, 0.0, 0.0);


const int ITERATIONS_BASE = 100;
const int ITERATIONS_PER_ZOOM = 30;
const int ITERATIONS_MIN = 100;
const int ITERATIONS_MAX = 10000;

const float ESCAPE_RADIUS = 1.0 / .0; // Infinity

void LOAD_DEFAULT(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	loadMandelbrot(position, zoom, orientationMatrix);
	position = subtract(position, multiply(ANIMATE_POSITION, 70.0));
}