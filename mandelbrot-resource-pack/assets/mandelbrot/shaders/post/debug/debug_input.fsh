#version 330
precision highp float;

uniform sampler2D InSampler;
uniform sampler2D InputControlSampler;

in vec2 texCoord;
out vec4 fragColor;

#moj_import <minecraft:globals.glsl>
#moj_import <mandelbrot:mat6.glsl>
#moj_import <mandelbrot:vec6.glsl>
#moj_import <mandelbrot:presets.glsl>
#moj_import <mandelbrot:config.glsl>
#moj_import <mandelbrot:input_mode.glsl>
#moj_import <mandelbrot:input.glsl>

// config
vec4 getCellColor(int index) {
	bool isBuffer = (index % 8) < 3;
	bool isOn = (inputControlInt & (1 << index)) != 0;

	vec3 bufferColor = vec3(0.0, 0.0, 1.0);
	vec3 mainColor = vec3(1.0, 0.0, 0.0);

	return vec4((isBuffer ? bufferColor : mainColor) * (isOn ? 1.0 : 0.3), 1.0);
}

vec4 getSeparatorColor(int index) {
	float brightness = index % 8 == 0 ? 1.0 : 0.1;
	return vec4(brightness, brightness, brightness, 1.0);
}

// main
void main() {
	// config
	int trackItemsCount = 24;

	int trackDirection = -1;
	vec2 trackMin = vec2(0.005, 1.0 - 30.0 / ScreenSize.y);
	vec2 trackMax = vec2(0.995, trackMin.y + 20.0 / ScreenSize.y);

	float separatorLength = 0.003;

	if (texCoord.x < trackMin.x || texCoord.x > trackMax.x ||
		texCoord.y < trackMin.y || texCoord.y > trackMax.y) {
		fragColor = texture(InSampler, texCoord);
		return;
	}

	float trackWidth = trackMax.x - trackMin.x;

	float fraction = trackDirection == -1 ?
		// right to left
		1.0 - (texCoord.x - trackMin.x) / (trackWidth + separatorLength) :
		// left to right
		(texCoord.x - trackMin.x + separatorLength) / (trackWidth + separatorLength);

	float currentPosition = fraction * float(trackItemsCount);
	int currentIndex = int(currentPosition);

	float separatorFraction = separatorLength * trackWidth * float(trackItemsCount);
	bool isSeparator = mod(currentPosition, 1.0) < separatorFraction;

	if (isSeparator) {
		fragColor = getSeparatorColor(currentIndex);
		return;
	}

	fragColor = getCellColor(currentIndex);
}
