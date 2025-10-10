vec4 blendOver(vec4 under, vec4 over) {
    float newAlpha = mix(under.w, 1.0, over.w);
    vec3 newColor = mix(under.w * under.xyz, over.xyz, over.w);
    float divideFactor = (newAlpha > 0.001 ? (1.0 / newAlpha) : 1.0);
    return vec4(divideFactor * newColor, newAlpha);
}

void renderIndicator(vec2 z, vec2 c, float indicatorSize, vec4 color) {
	float distanceTo = length(z - c);
	float threshold = indicatorSize;

	if (distanceTo < threshold) {
		fragColor = blendOver(fragColor, color);
	}
}