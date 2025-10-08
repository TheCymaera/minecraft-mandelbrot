struct Mat6 {
	float m[36]; // 6x6 matrix stored as array
};

Mat6 mat6Identity() {
	Mat6 result;
	for (int i = 0; i < 36; i++) {
		result.m[i] = 0.0;
	}
	for (int i = 0; i < 6; i++) {
		result.m[i * 6 + i] = 1.0;
	}
	return result;
}

float mat6GetElement(Mat6 mat, int row, int column) {
	return mat.m[column * 6 + row];
}

void mat6SetElement(inout Mat6 mat, int row, int column, float value) {
	mat.m[column * 6 + row] = value;
}

Mat6 mat6Multiply(Mat6 a, Mat6 b) {
	Mat6 result;
	for (int i = 0; i < 36; i++) {
		result.m[i] = 0.0;
	}
	
	for (int i = 0; i < 6; i++) {
		for (int j = 0; j < 6; j++) {
			float sum = 0.0;
			for (int k = 0; k < 6; k++) {
				sum += mat6GetElement(a, i, k) * mat6GetElement(b, k, j);
			}
			mat6SetElement(result, i, j, sum);
		}
	}
	return result;
}

Mat6 mat6RotationFromAxisIndices(int axisIndex1, int axisIndex2, float angle) {
	Mat6 matrix = mat6Identity();
	float cosAngle = cos(angle);
	float sinAngle = sin(angle);
	
	mat6SetElement(matrix, axisIndex1, axisIndex1, cosAngle);
	mat6SetElement(matrix, axisIndex1, axisIndex2, -sinAngle);
	mat6SetElement(matrix, axisIndex2, axisIndex1, sinAngle);
	mat6SetElement(matrix, axisIndex2, axisIndex2, cosAngle);

	return matrix;
}

Mat6 mat6CreatePlaneMapping(int fromAxis1, int fromAxis2, int toAxis1, int toAxis2) {
	Mat6 rot1 = mat6RotationFromAxisIndices(fromAxis1, toAxis1, 3.14159265359 / 2.0);
	Mat6 rot2 = mat6RotationFromAxisIndices(fromAxis2, toAxis2, 3.14159265359 / 2.0);
	return mat6Multiply(rot1, rot2);
}