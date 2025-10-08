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

void loadChaoticInsetTendrils(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	loadJulia(position, zoom, orientationMatrix);
	position = Vec6(-0.8211703852540941,0,0,0,2.468589188208372,0);
}

void loadCrystalCurls(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	loadJulia(position, zoom, orientationMatrix);
	position = Vec6(-0.42616171636331074,-0.07077348924167673,0,0,1.81527956881325,0.03477538725099522);
}

void loadNoiseFans(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	loadJulia(position, zoom, orientationMatrix);
	position = Vec6(-0.7120138112449429,-0.18859812406839832,0,0,2.164169878851226,0.2327772914523044);
}

void loadChaoticCirclet(out Vec6 position, out float zoom, out Mat6 orientationMatrix) {
	loadJulia(position, zoom, orientationMatrix);
	position = Vec6(0.6998502967609382,-0.5197771566971138,0,0,8.925454662238137,0);
}