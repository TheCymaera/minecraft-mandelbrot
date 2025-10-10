#version 330
precision highp float;

uniform sampler2D InSampler;
uniform sampler2D StateSampler;

in vec2 texCoord;
out vec4 fragColor;

#moj_import <minecraft:globals.glsl>
#moj_import <mandelbrot:mat6.glsl>
#moj_import <mandelbrot:vec6.glsl>
#moj_import <mandelbrot:persistence.glsl>
#moj_import <mandelbrot:persistence_layout.glsl>

// config
vec4 getCellColor(int index) {
	return texelFetch(StateSampler, ivec2(index, 0), 0);
}

vec4 getSeparatorColor(int index) {
	float brightness =
		index % 8 == 0 ? 1.0 :
		index % 4 == 0 ? 0.3 : 0.1;
	return vec4(1.0, 1.0, 1.0, 1.0) * brightness;
}

// main
void main() {
	// config
	int trackItemsCount = textureSize(StateSampler, 0).x;

	int trackDirection = 1;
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
