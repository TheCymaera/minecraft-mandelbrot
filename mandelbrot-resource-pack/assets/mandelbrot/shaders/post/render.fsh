#version 400
precision highp float;

in vec2 texCoord;
out vec4 fragColor;

uniform sampler2D InputControlSampler;
uniform sampler2D StateSampler;

#moj_import <minecraft:globals.glsl>
#moj_import <mandelbrot:mat6.glsl>
#moj_import <mandelbrot:vec6.glsl>
#moj_import <mandelbrot:presets.glsl>
#moj_import <mandelbrot:config.glsl>
#moj_import <mandelbrot:persistence.glsl>
#moj_import <mandelbrot:persistence_layout.glsl>
#moj_import <mandelbrot:input_mode.glsl>
#moj_import <mandelbrot:input.glsl>
#moj_import <mandelbrot:indicators.glsl>

struct ColorStop {
	float position;
	vec4 color;
};

ColorStop gradient[5] = ColorStop[5](
	ColorStop(0.0, vec4(0.0 / 255.0, 7.0 / 255.0, 100.0 / 255.0, 1.0)),
	ColorStop(0.16, vec4(32.0 / 255.0, 107.0 / 255.0, 203.0 / 255.0, 1.0)),
	ColorStop(0.42, vec4(237.0 / 255.0, 255.0 / 255.0, 255.0 / 255.0, 1.0)),
	ColorStop(0.6425, vec4(255.0 / 255.0, 170.0 / 255.0, 0.0 / 255.0, 1.0)),
	ColorStop(0.8575, vec4(0.0 / 255.0, 0.0 / 255.0, 0.0 / 255.0, 1.0))
);

vec4 sampleGradient(float position) {
	int maxIndex = gradient.length() - 1;
	for (int i = 0; i < maxIndex; i++) {
		if (position >= gradient[i].position && position <= gradient[i + 1].position) {
			float t = (position - gradient[i].position) / (gradient[i + 1].position - gradient[i].position);
			return mix(gradient[i].color, gradient[i + 1].color, t);
		}
	}
	return gradient[maxIndex].color;
}

vec2 complexPow(vec2 num, vec2 exponent) {
	float r = length(num);

	if (r == 0.0) return vec2(0.0, 0.0);

	float theta = atan(num.y, num.x);
	float logR = log(r);

	float newR = pow(r, exponent.x) * exp(-exponent.y * theta);
	float newTheta = exponent.x * theta + exponent.y * logR;

	return vec2(newR * cos(newTheta), newR * sin(newTheta));
}

void main() {
	if (!isEnabled()) {
		fragColor = texelFetch(InputControlSampler, ivec2(gl_FragCoord.xy), 0);
		return;
	}

	// Load persisted values
	Vec6 position = read(PERSIST_POSITION);
	float zoom = pow(2.0, read(PERSIST_ZOOM));
	Mat6 orientationMatrix = read(PERSIST_ORIENTATION_MATRIX);

	// Calculate pixel position
	float aspectRatio = ScreenSize.x / ScreenSize.y;
	vec2 pixelOffset2D = (texCoord - vec2(0.5)) / zoom;
	pixelOffset2D.y /= aspectRatio;

	Vec6 pixelPosition = add(position, mat6MultiplyVec6(orientationMatrix, Vec6(pixelOffset2D.x, pixelOffset2D.y, 0.0, 0.0, 0.0, 0.0)));
	pixelPosition = roundToNearbyCardinalAxis(pixelPosition);

	// Extract z, c, and e
	vec2 z = vec2(pixelPosition.z, pixelPosition.w);
	vec2 c = vec2(pixelPosition.x, pixelPosition.y);
	vec2 e = vec2(pixelPosition.v, pixelPosition.u);

	Vec6 relativePosition = mat6MultiplyTransposeVec6(orientationMatrix, position);
	vec2 cPixelRelative = vec2(relativePosition.x, relativePosition.y) + pixelOffset2D;
	vec2 zRelative = vec2(relativePosition.z, relativePosition.w);
	vec2 eRelative = vec2(relativePosition.v, relativePosition.u);

	int itemId = getItemId();

	// Calculate max iterations based on zoom
	int maxIterations = clamp(int(float(ITERATIONS_BASE) + log2(zoom) * float(ITERATIONS_PER_ZOOM)), ITERATIONS_MIN, ITERATIONS_MAX);

	// Mandelbrot iteration
	vec2 z0 = z;
	int iterations = 0;
	while (dot(z, z) < ESCAPE_RADIUS * ESCAPE_RADIUS && iterations < maxIterations) {
		z = complexPow(z, e) + c;
		iterations++;
	}
	
	float colorValue = float(iterations) / float(maxIterations);
	fragColor = sampleGradient(colorValue);

	// Render indicators
	if (itemId == ITEM_JULIA) renderIndicator(cPixelRelative, zRelative, Z_INDICATOR_RADIUS / zoom, Z_INDICATOR_COLOR);
	if (itemId == ITEM_EXPONENT || itemId == ITEM_JULIA_TO_EXPONENT) renderIndicator(cPixelRelative, eRelative, E_INDICATOR_RADIUS / zoom, E_INDICATOR_COLOR);
}
