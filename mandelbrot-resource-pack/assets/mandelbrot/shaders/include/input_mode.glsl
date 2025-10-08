struct PlaneMapping {
	int axis1;
	int axis2;
};

struct RotationPlaneList {
	PlaneMapping items[2];
	int count;
};

struct InputMode {
	Vec6 horizontalAxis;
	Vec6 verticalAxis;
	RotationPlaneList rotationPlanes;
	float moveSpeed;
	float velocityLerp;
	float rotateSpeed;
	float rotationalVelocityLerp;
	float zoomSpeed;
};

RotationPlaneList createRotationPlane(int fromAxis, int toAxis) {
	RotationPlaneList list;
	list.count = 1;
	list.items[0] = PlaneMapping(fromAxis, toAxis);
	return list;
}

RotationPlaneList createPlaneMappings(int fromAxis, int fromAxis2, int toAxis, int toAxis2) {
	RotationPlaneList list;
	list.count = 2;
	list.items[0] = PlaneMapping(fromAxis, toAxis);
	list.items[1] = PlaneMapping(fromAxis2, toAxis2);
	return list;
}

RotationPlaneList createEmptyPlaneMappings() {
	RotationPlaneList list;
	list.count = 0;
	return list;
}

RotationPlaneList createRotationPlanesFromIndex(int index) {
	if (index == 0 ) return createRotationPlane(X_INDEX, Y_INDEX);
	if (index == 1 ) return createRotationPlane(X_INDEX, Z_INDEX);
	if (index == 2 ) return createRotationPlane(X_INDEX, W_INDEX);
	if (index == 3 ) return createRotationPlane(X_INDEX, V_INDEX);
	if (index == 4 ) return createRotationPlane(X_INDEX, U_INDEX);
	if (index == 5 ) return createRotationPlane(Y_INDEX, Z_INDEX);
	if (index == 6 ) return createRotationPlane(Y_INDEX, W_INDEX);
	if (index == 7 ) return createRotationPlane(Y_INDEX, V_INDEX);
	if (index == 8 ) return createRotationPlane(Y_INDEX, U_INDEX);
	if (index == 9 ) return createRotationPlane(Z_INDEX, W_INDEX);
	if (index == 10) return createRotationPlane(Z_INDEX, V_INDEX);
	if (index == 11) return createRotationPlane(Z_INDEX, U_INDEX);
	if (index == 12) return createRotationPlane(W_INDEX, V_INDEX);
	if (index == 13) return createRotationPlane(W_INDEX, U_INDEX);
	return createRotationPlane(V_INDEX, U_INDEX);
}

InputMode getRegularInputMode() {
	InputMode mode;
	mode.horizontalAxis = VEC6_X;
	mode.verticalAxis = VEC6_Y;
	mode.moveSpeed = REGULAR_MOVE_SPEED;
	mode.velocityLerp = REGULAR_VELOCITY_LERP;
	mode.rotateSpeed = ROTATE_SPEED;
	mode.rotationalVelocityLerp = ROTATIONAL_VELOCITY_LERP;
	mode.rotationPlanes = createEmptyPlaneMappings();
	mode.zoomSpeed = ZOOM_SPEED;
	return mode;
}

InputMode getJuliaInputMode() {
	InputMode mode;
	mode.horizontalAxis = VEC6_Z;
	mode.verticalAxis = VEC6_W;
	mode.rotationPlanes = createPlaneMappings(X_INDEX, Y_INDEX, Z_INDEX, W_INDEX);
	mode.moveSpeed = JULIA_MOVE_SPEED;
	mode.velocityLerp = JULIA_VELOCITY_LERP;
	mode.rotateSpeed = ROTATE_SPEED;
	mode.rotationalVelocityLerp = ROTATIONAL_VELOCITY_LERP;
	mode.zoomSpeed = 0.0;
	return mode;
}

InputMode getExponentInputMode() {
	InputMode mode;
	mode.horizontalAxis = VEC6_V;
	mode.verticalAxis = VEC6_U;
	mode.rotationPlanes = createPlaneMappings(X_INDEX, Y_INDEX, V_INDEX, U_INDEX);
	mode.moveSpeed = EXPONENT_MOVE_SPEED;
	mode.velocityLerp = EXPONENT_VELOCITY_LERP;
	mode.rotateSpeed = ROTATE_SPEED;
	mode.rotationalVelocityLerp = ROTATIONAL_VELOCITY_LERP;
	mode.zoomSpeed = 0.0;
	return mode;
}

InputMode getJuliaToExponentInputMode() {
	InputMode mode = getExponentInputMode();
	mode.rotationPlanes = createPlaneMappings(Z_INDEX, W_INDEX, V_INDEX, U_INDEX);
	return mode;
}