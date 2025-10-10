void loadMandelbrot(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	position = Vec6(0.0, 0.0, 0.0, 0.0, 2.0, 0.0);
	zoom = -2.3;
	orientationMatrix = mat6Identity();
}

void loadJulia(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	position = Vec6(0.0, 0.0, 0.0, 0.0, 2.0, 0.0);
	zoom = -2.3;
	orientationMatrix = mat6CreatePlaneMapping(X_INDEX, Y_INDEX, Z_INDEX, W_INDEX);
}

void loadExponential(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	position = Vec6(0.0, 0.0, 0.0, 0.0, 2.0, 0.0);
	zoom = -2.3;
	orientationMatrix = mat6CreatePlaneMapping(X_INDEX, Y_INDEX, V_INDEX, U_INDEX);
}