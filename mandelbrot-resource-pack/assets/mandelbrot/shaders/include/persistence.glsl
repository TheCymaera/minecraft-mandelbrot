struct FloatPersist {
	ivec2 coords;
};

struct BoolPersist {
	ivec2 coords;
};

struct Vec6Persist {
	ivec2 baseCoords;
	ivec2 stride;
};

struct Mat6Persist {
	ivec2 baseCoords;
	ivec2 stride;
};

float unpackFloat(vec4 v) {
	uvec4 bytes = uvec4(v * 255.0 + 0.5); // +0.5 for proper rounding
	uint bits = (bytes.x << 24) | (bytes.y << 16) | (bytes.z << 8) | bytes.w;
	return uintBitsToFloat(bits);
}

vec4 packFloat(float v) {
	uint bits = floatBitsToUint(v); 
	return vec4(
		float((bits >> 24) & 0xFFu) / 255.0,
		float((bits >> 16) & 0xFFu) / 255.0,
		float((bits >> 8) & 0xFFu) / 255.0,
		float(bits & 0xFFu) / 255.0
	);
}

bool isCurrentFrag(FloatPersist storage) {
	return storage.coords == ivec2(gl_FragCoord.xy);
}

bool isCurrentFrag(BoolPersist storage) {
	return storage.coords == ivec2(gl_FragCoord.xy);
}

bool isCurrentFrag(Mat6Persist storage) {
	ivec2 fragCoords = ivec2(gl_FragCoord.xy);
	return fragCoords.x >= storage.baseCoords.x && fragCoords.x <= storage.baseCoords.x + 36 * storage.stride.x &&
		   fragCoords.y >= storage.baseCoords.y && fragCoords.y <= storage.baseCoords.y + 36 * storage.stride.y;
}

float read(FloatPersist storage) {
	vec4 packedData = texelFetch(StateSampler, storage.coords, 0);
	return unpackFloat(packedData);
}

vec4 pack(FloatPersist storage, float value) {
	return packFloat(value);
}

bool read(BoolPersist storage) {
	vec4 packedData = texelFetch(StateSampler, storage.coords, 0);
	return packedData.r > 0.5;
}

vec4 pack(BoolPersist storage, bool value) {
	return vec4(value ? 1.0 : 0.0, 0.0, 0.0, 1.0);
}

void write(FloatPersist storage, float value) {
	if (!isCurrentFrag(storage)) return;
	fragColor = pack(storage, value);
}

void write(BoolPersist storage, bool value) {
	if (!isCurrentFrag(storage)) return;
	fragColor = pack(storage, value);
}

Vec6 read(Vec6Persist storage) {
	Vec6 result;
	result.x = read(FloatPersist(storage.baseCoords + 0 * storage.stride));
	result.y = read(FloatPersist(storage.baseCoords + 1 * storage.stride));
	result.z = read(FloatPersist(storage.baseCoords + 2 * storage.stride));
	result.w = read(FloatPersist(storage.baseCoords + 3 * storage.stride));
	result.v = read(FloatPersist(storage.baseCoords + 4 * storage.stride));
	result.u = read(FloatPersist(storage.baseCoords + 5 * storage.stride));
	return result;
}

void write(Vec6Persist storage, Vec6 value) {
	write(FloatPersist(storage.baseCoords + 0 * storage.stride), value.x);
	write(FloatPersist(storage.baseCoords + 1 * storage.stride), value.y);
	write(FloatPersist(storage.baseCoords + 2 * storage.stride), value.z);
	write(FloatPersist(storage.baseCoords + 3 * storage.stride), value.w);
	write(FloatPersist(storage.baseCoords + 4 * storage.stride), value.v);
	write(FloatPersist(storage.baseCoords + 5 * storage.stride), value.u);
}

Mat6 read(Mat6Persist storage) {
	Mat6 result;
	for (int i = 0; i < 36; i++) {
		ivec2 coords = storage.baseCoords + storage.stride * i;
		result.m[i] = read(FloatPersist(coords));
	}
	return result;
}

void write(Mat6Persist storage, Mat6 value) {
	for (int i = 0; i < 36; i++) {
		ivec2 coords = storage.baseCoords + storage.stride * i;
		write(FloatPersist(coords), value.m[i]);
	}
}