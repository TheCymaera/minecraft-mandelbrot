struct Vec6 {
	float x, y, z, w, v, u;
};

const Vec6 VEC6_ZERO = Vec6(0.0, 0.0, 0.0, 0.0, 0.0, 0.0);

const Vec6 VEC6_X = Vec6(1.0, 0.0, 0.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_Y = Vec6(0.0, 1.0, 0.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_Z = Vec6(0.0, 0.0, 1.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_W = Vec6(0.0, 0.0, 0.0, 1.0, 0.0, 0.0);
const Vec6 VEC6_V = Vec6(0.0, 0.0, 0.0, 0.0, 1.0, 0.0);
const Vec6 VEC6_U = Vec6(0.0, 0.0, 0.0, 0.0, 0.0, 1.0);

const Vec6 VEC6_NEG_X = Vec6(-1.0, 0.0, 0.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_NEG_Y = Vec6(0.0, -1.0, 0.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_NEG_Z = Vec6(0.0, 0.0, -1.0, 0.0, 0.0, 0.0);
const Vec6 VEC6_NEG_W = Vec6(0.0, 0.0, 0.0, -1.0, 0.0, 0.0);
const Vec6 VEC6_NEG_V = Vec6(0.0, 0.0, 0.0, 0.0, -1.0, 0.0);
const Vec6 VEC6_NEG_U = Vec6(0.0, 0.0, 0.0, 0.0, 0.0, -1.0);

Vec6 add(Vec6 a, Vec6 b) {
	return Vec6(a.x + b.x, a.y + b.y, a.z + b.z, a.w + b.w, a.v + b.v, a.u + b.u);
}

Vec6 subtract(Vec6 a, Vec6 b) {
	return Vec6(a.x - b.x, a.y - b.y, a.z - b.z, a.w - b.w, a.v - b.v, a.u - b.u);
}

Vec6 multiply(Vec6 v, float s) {
	return Vec6(v.x * s, v.y * s, v.z * s, v.w * s, v.v * s, v.u * s);
}

Vec6 vec6Mix(Vec6 a, Vec6 b, float t) {
	return Vec6(
		mix(a.x, b.x, t),
		mix(a.y, b.y, t),
		mix(a.z, b.z, t),
		mix(a.w, b.w, t),
		mix(a.v, b.v, t),
		mix(a.u, b.u, t)
	);
}

float vec6Length(Vec6 v) {
	return sqrt(v.x*v.x + v.y*v.y + v.z*v.z + v.w*v.w + v.v*v.v + v.u*v.u);
}

Vec6 vec6Normalize(Vec6 v) {
	float len = vec6Length(v);
	if (len > 0.0) return multiply(v, 1.0 / len);
	return v;
}

Vec6 mat6MultiplyVec6(Mat6 m, Vec6 v) {
	Vec6 result;
	result.x = mat6GetElement(m, 0, 0) * v.x + mat6GetElement(m, 0, 1) * v.y + mat6GetElement(m, 0, 2) * v.z + mat6GetElement(m, 0, 3) * v.w + mat6GetElement(m, 0, 4) * v.v + mat6GetElement(m, 0, 5) * v.u;
	result.y = mat6GetElement(m, 1, 0) * v.x + mat6GetElement(m, 1, 1) * v.y + mat6GetElement(m, 1, 2) * v.z + mat6GetElement(m, 1, 3) * v.w + mat6GetElement(m, 1, 4) * v.v + mat6GetElement(m, 1, 5) * v.u;
	result.z = mat6GetElement(m, 2, 0) * v.x + mat6GetElement(m, 2, 1) * v.y + mat6GetElement(m, 2, 2) * v.z + mat6GetElement(m, 2, 3) * v.w + mat6GetElement(m, 2, 4) * v.v + mat6GetElement(m, 2, 5) * v.u;
	result.w = mat6GetElement(m, 3, 0) * v.x + mat6GetElement(m, 3, 1) * v.y + mat6GetElement(m, 3, 2) * v.z + mat6GetElement(m, 3, 3) * v.w + mat6GetElement(m, 3, 4) * v.v + mat6GetElement(m, 3, 5) * v.u;
	result.v = mat6GetElement(m, 4, 0) * v.x + mat6GetElement(m, 4, 1) * v.y + mat6GetElement(m, 4, 2) * v.z + mat6GetElement(m, 4, 3) * v.w + mat6GetElement(m, 4, 4) * v.v + mat6GetElement(m, 4, 5) * v.u;
	result.u = mat6GetElement(m, 5, 0) * v.x + mat6GetElement(m, 5, 1) * v.y + mat6GetElement(m, 5, 2) * v.z + mat6GetElement(m, 5, 3) * v.w + mat6GetElement(m, 5, 4) * v.v + mat6GetElement(m, 5, 5) * v.u;
	return result;
}

Vec6 mat6MultiplyTransposeVec6(Mat6 m, Vec6 v) {
	Vec6 result;
	result.x = mat6GetElement(m, 0, 0) * v.x + mat6GetElement(m, 1, 0) * v.y + mat6GetElement(m, 2, 0) * v.z + mat6GetElement(m, 3, 0) * v.w + mat6GetElement(m, 4, 0) * v.v + mat6GetElement(m, 5, 0) * v.u;
	result.y = mat6GetElement(m, 0, 1) * v.x + mat6GetElement(m, 1, 1) * v.y + mat6GetElement(m, 2, 1) * v.z + mat6GetElement(m, 3, 1) * v.w + mat6GetElement(m, 4, 1) * v.v + mat6GetElement(m, 5, 1) * v.u;
	result.z = mat6GetElement(m, 0, 2) * v.x + mat6GetElement(m, 1, 2) * v.y + mat6GetElement(m, 2, 2) * v.z + mat6GetElement(m, 3, 2) * v.w + mat6GetElement(m, 4, 2) * v.v + mat6GetElement(m, 5, 2) * v.u;
	result.w = mat6GetElement(m, 0, 3) * v.x + mat6GetElement(m, 1, 3) * v.y + mat6GetElement(m, 2, 3) * v.z + mat6GetElement(m, 3, 3) * v.w + mat6GetElement(m, 4, 3) * v.v + mat6GetElement(m, 5, 3) * v.u;
	result.v = mat6GetElement(m, 0, 4) * v.x + mat6GetElement(m, 1, 4) * v.y + mat6GetElement(m, 2, 4) * v.z + mat6GetElement(m, 3, 4) * v.w + mat6GetElement(m, 4, 4) * v.v + mat6GetElement(m, 5, 4) * v.u;
	result.u = mat6GetElement(m, 0, 5) * v.x + mat6GetElement(m, 1, 5) * v.y + mat6GetElement(m, 2, 5) * v.z + mat6GetElement(m, 3, 5) * v.w + mat6GetElement(m, 4, 5) * v.v + mat6GetElement(m, 5, 5) * v.u;
	return result;
}

// Axis indices
const int X_INDEX = 0;
const int Y_INDEX = 1;
const int Z_INDEX = 2;
const int W_INDEX = 3;
const int V_INDEX = 4;
const int U_INDEX = 5;

Vec6 vec6FromIndex(int index) {
	if (index == 0) return Vec6(1.0, 0.0, 0.0, 0.0, 0.0, 0.0);
	if (index == 1) return Vec6(0.0, 1.0, 0.0, 0.0, 0.0, 0.0);
	if (index == 2) return Vec6(0.0, 0.0, 1.0, 0.0, 0.0, 0.0);
	if (index == 3) return Vec6(0.0, 0.0, 0.0, 1.0, 0.0, 0.0);
	if (index == 4) return Vec6(0.0, 0.0, 0.0, 0.0, 1.0, 0.0);
	if (index == 5) return Vec6(0.0, 0.0, 0.0, 0.0, 0.0, 1.0);
	return Vec6(0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
}

Vec6 snapToCardinalDirection(Vec6 vec, float threshold) {
	if (vec.x > 1.0 - threshold) return VEC6_X;
	if (vec.x < -1.0 + threshold) return VEC6_NEG_X;
	if (vec.y > 1.0 - threshold) return VEC6_Y;
	if (vec.y < -1.0 + threshold) return VEC6_NEG_Y;
	if (vec.z > 1.0 - threshold) return VEC6_Z;
	if (vec.z < -1.0 + threshold) return VEC6_NEG_Z;
	if (vec.w > 1.0 - threshold) return VEC6_W;
	if (vec.w < -1.0 + threshold) return VEC6_NEG_W;
	if (vec.v > 1.0 - threshold) return VEC6_V;
	if (vec.v < -1.0 + threshold) return VEC6_NEG_V;
	if (vec.u > 1.0 - threshold) return VEC6_U;
	if (vec.u < -1.0 + threshold) return VEC6_NEG_U;
	return vec;
}

Vec6 snapToCardinalDirection(Vec6 vec) {
	return snapToCardinalDirection(vec, 0.0001);
}

Vec6 roundToNearbyCardinalAxis(Vec6 vec, float threshold) {
	Vec6 result = vec;
	
	if (result.x < threshold && result.x > -threshold) result.x = 0.0;
	if (result.y < threshold && result.y > -threshold) result.y = 0.0;
	if (result.z < threshold && result.z > -threshold) result.z = 0.0;
	if (result.w < threshold && result.w > -threshold) result.w = 0.0;
	if (result.v < threshold && result.v > -threshold) result.v	= 0.0;
	if (result.u < threshold && result.u > -threshold) result.u = 0.0;
	
	return result;
}

Vec6 roundToNearbyCardinalAxis(Vec6 vec) {
	return roundToNearbyCardinalAxis(vec, 0.0001);
}