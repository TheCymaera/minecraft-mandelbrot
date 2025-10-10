#version 330
precision highp float;

uniform sampler2D InputControlSampler;
uniform sampler2D StateSampler;

in vec2 texCoord;
out vec4 fragColor;

#moj_import <minecraft:globals.glsl>
#moj_import <mandelbrot:mat6.glsl>
#moj_import <mandelbrot:vec6.glsl>
#moj_import <mandelbrot:persistence.glsl>
#moj_import <mandelbrot:persistence_layout.glsl>
#moj_import <mandelbrot:presets.glsl>
#moj_import <mandelbrot:config.glsl>
#moj_import <mandelbrot:input_mode.glsl>
#moj_import <mandelbrot:input.glsl>

/**
 * Calculates a frame-rate independent lerp
 */
float expLerp(float lerpAmount, float deltaTime) {
	return 1.0 - exp(-lerpAmount * deltaTime);
}

void main() {
	if (!isEnabled()) {
		fragColor = texelFetch(StateSampler, ivec2(gl_FragCoord.xy), 0);
		return;
	}

	// Calculate delta time
	const float TIME_SCALE = 24000.0 / 20.0;
	
	float currentGameTime = GameTime;
	float lastGameTime = read(PERSIST_LAST_GAME_TIME);

	if (lastGameTime > currentGameTime) currentGameTime += 1.0;

	float deltaTime = (currentGameTime - lastGameTime) * TIME_SCALE;
	deltaTime = clamp(deltaTime, 0.0, 1.0 / 30.0);
	
	// Load state
	Vec6 position = read(PERSIST_POSITION);
	Vec6 velocity = read(PERSIST_VELOCITY);
	float zoom = read(PERSIST_ZOOM);
	float zoomVelocity = read(PERSIST_ZOOM_VELOCITY);
	float rotationVelocity = read(PERSIST_ROTATION_VELOCITY);
	float speedScale = read(PERSIST_SPEED_SCALE);
	Mat6 orientationMatrix = read(PERSIST_ORIENTATION_MATRIX);

	// Reset
	int itemId = getItemId();

	bool isInitialized = read(PERSIST_IS_INITIALIZED);
	if (!isInitialized) {
		LOAD_DEFAULT(position, zoom, orientationMatrix);
		speedScale = 1.0;
	}

	if (itemId == ITEM_LOAD_MANDELBROT) loadMandelbrot(position, zoom, orientationMatrix);
	if (itemId == ITEM_LOAD_JULIA) loadJulia(position, zoom, orientationMatrix);
	if (itemId == ITEM_LOAD_EXPONENTIAL) loadExponential(position, zoom, orientationMatrix);

	if (!isInitialized || itemId == ITEM_LOAD_MANDELBROT || itemId == ITEM_LOAD_JULIA || itemId == ITEM_LOAD_EXPONENTIAL) {
		velocity = VEC6_ZERO;
		zoomVelocity = 0.0;
		rotationVelocity = 0.0;
	}

	if (itemId == ITEM_SPEED_1_00) speedScale = 1.0;
	if (itemId == ITEM_SPEED_0_50) speedScale = 0.5;
	if (itemId == ITEM_SPEED_0_25) speedScale = 0.25;
	if (itemId == ITEM_SPEED_0_10) speedScale = 0.1;

	// Process input
	vec2 moveDirection = vec2(0.0);
	float secondaryMovement = 0.0;

	if (isMovingLeft()) moveDirection.x -= 1.0;
	if (isMovingRight()) moveDirection.x += 1.0;

	if (isMovingUp()) moveDirection.y += 1.0;
	if (isMovingDown()) moveDirection.y -= 1.0;

	if (isSneaking()) secondaryMovement -= 1.0;
	if (isJumping()) secondaryMovement += 1.0;

	if (length(moveDirection) > 0.0) moveDirection = normalize(moveDirection);


	// Calculate target velocity
	InputMode inputMode = getInputMode();

	Vec6 horizontalAxis = inputMode.horizontalAxis;
	if (MOVE_ON_LOCAL_AXES) horizontalAxis = mat6MultiplyVec6(orientationMatrix, inputMode.horizontalAxis);
	
	Vec6 verticalAxis = inputMode.verticalAxis;
	if (MOVE_ON_LOCAL_AXES) verticalAxis = mat6MultiplyVec6(orientationMatrix, inputMode.verticalAxis);

	Vec6 targetVelocity = add(multiply(horizontalAxis, moveDirection.x), multiply(verticalAxis, moveDirection.y));
	targetVelocity = snapToCardinalDirection(targetVelocity);
	targetVelocity = multiply(targetVelocity, speedScale * inputMode.moveSpeed);

	float targetZoomVelocity = secondaryMovement * inputMode.zoomSpeed * speedScale;
	float targetRotationVelocity = secondaryMovement * inputMode.rotateSpeed * speedScale;

	// Accelerate towards target velocity
	float velocityLerpFactor = expLerp(inputMode.velocityLerp / SPRING_SCALE / speedScale, deltaTime);
	float rotationVelocityLerpFactor = expLerp(inputMode.rotationalVelocityLerp / SPRING_SCALE / speedScale, deltaTime);
	
	velocity = vec6Mix(velocity, targetVelocity, velocityLerpFactor);
	zoomVelocity = mix(zoomVelocity, targetZoomVelocity, velocityLerpFactor);
	rotationVelocity = mix(rotationVelocity, targetRotationVelocity, rotationVelocityLerpFactor);

	// Apply velocity
	zoom += zoomVelocity * deltaTime;
	float zoomLevel = pow(2.0, zoom);

	Vec6 scaledVelocity = multiply(velocity, deltaTime / zoomLevel);
	position = add(position, scaledVelocity);

	position = add(position, multiply(ANIMATE_POSITION, deltaTime));

	// Apply rotation
	bool currentFragIsRotation = isCurrentFrag(PERSIST_ORIENTATION_MATRIX);

	if (currentFragIsRotation) for (int i = 0; i < inputMode.rotationPlanes.count; i++) {
		PlaneMapping mapping = inputMode.rotationPlanes.items[i];

		float rotationAmount = rotationVelocity * deltaTime;

		if (CLAMP_ROTATION) {
			//float c = mat6GetElement(orientationMatrix, mapping.axis1, mapping.axis1);
			//float s = mat6GetElement(orientationMatrix, mapping.axis2, mapping.axis1);
			//float currentRot = atan(s, c);

			float c = mat6GetElement(orientationMatrix, mapping.axis2, mapping.axis2);
			float s = mat6GetElement(orientationMatrix, mapping.axis1, mapping.axis2);
			float currentRot = -atan(s, c);

			const float minRot = 0.0;
			const float maxRot = 3.14159265359 / 2.0;
			//const float minRot = -3.14159265359 / 2.0;
			//const float maxRot = 0.0;

			float newRot = currentRot + rotationAmount;
			float clampedRot = clamp(newRot, minRot, maxRot);
			rotationAmount = clampedRot - currentRot;
		}

		Mat6 rotationMatrix = mat6RotationFromAxisIndices(mapping.axis1, mapping.axis2, rotationAmount);
		orientationMatrix = mat6Multiply(rotationMatrix, orientationMatrix);
	}

	// Zero velocities
	const float margin = 0.01;
	if (vec6Length(velocity) < margin && targetVelocity == VEC6_ZERO) velocity = VEC6_ZERO;
	if (abs(zoomVelocity) < margin && targetZoomVelocity == 0.0) zoomVelocity = 0.0;
	if (abs(rotationVelocity) < margin && targetRotationVelocity == 0.0) rotationVelocity = 0.0;

	// Save values
	fragColor = texelFetch(StateSampler, ivec2(gl_FragCoord.xy), 0);
	
	write(PERSIST_POSITION, position);
	write(PERSIST_VELOCITY, velocity);
	
	write(PERSIST_ZOOM, zoom);
	write(PERSIST_ZOOM_VELOCITY, zoomVelocity);

	write(PERSIST_SPEED_SCALE, speedScale);

	write(PERSIST_ORIENTATION_MATRIX, orientationMatrix);
	write(PERSIST_ROTATION_VELOCITY, rotationVelocity);

	write(PERSIST_LAST_GAME_TIME, currentGameTime);
	write(PERSIST_IS_INITIALIZED, true);
}
