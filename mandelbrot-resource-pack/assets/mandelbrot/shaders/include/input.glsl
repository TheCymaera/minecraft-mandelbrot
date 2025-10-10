const int BIT_FLAG_LEFT = 8;
const int BIT_FLAG_RIGHT = 16;
const int BIT_FLAG_BACKWARD = 32;
const int BIT_FLAG_FORWARD = 64;
const int BIT_FLAG_SNEAK = 128;
const int BIT_FLAG_JUMP = 2048;

const int BIT_FLAG_ENABLED = 8388608;

const int BITSHIFT_ITEM_ID = 12;

const int ITEM_JULIA = 1;
const int ITEM_EXPONENT = 2;
const int ITEM_JULIA_TO_EXPONENT = 3;

const int ITEM_SPEED_1_00 = 4;
const int ITEM_SPEED_0_50 = 5;
const int ITEM_SPEED_0_25 = 6;
const int ITEM_SPEED_0_10 = 7;

const int ITEM_LOAD_MANDELBROT = 8;
const int ITEM_LOAD_JULIA = 9;
const int ITEM_LOAD_EXPONENTIAL = 10;

//vec4 inputControlData = texture(InputControlSampler, vec2(0.5, 0.5));

//int inputControlInt = int(inputControlData.b * 255.0) +
//	(int(inputControlData.g * 255.0) << 8) +
//	(int(inputControlData.r * 255.0) << 16);

bool inputControlIntIsInitialized = false;
int inputControlInt = 0;
int getInputControlInt() {
	if (!inputControlIntIsInitialized) {
		inputControlIntIsInitialized = true;
		
		vec4 inputControlData = texture(InputControlSampler, vec2(0.5, 0.5));
		
		inputControlInt = int(inputControlData.b * 255.0) +
			(int(inputControlData.g * 255.0) << 8) +
			(int(inputControlData.r * 255.0) << 16);
	}

	return inputControlInt;
}

bool isEnabled() {
	return (getInputControlInt() & BIT_FLAG_ENABLED) != 0;
}

bool isMovingLeft() {
	return (getInputControlInt() & BIT_FLAG_LEFT) != 0;
}

bool isMovingRight() {
	return (getInputControlInt() & BIT_FLAG_RIGHT) != 0;
}

bool isMovingDown() {
	return (getInputControlInt() & BIT_FLAG_BACKWARD) != 0;
}

bool isMovingUp() {
	return (getInputControlInt() & BIT_FLAG_FORWARD) != 0;
}

bool isSneaking() {
	return (getInputControlInt() & BIT_FLAG_SNEAK) != 0;
}

bool isJumping() {
	return (getInputControlInt() & BIT_FLAG_JUMP) != 0;
}

int getItemId() {
	int type = (getInputControlInt() >> BITSHIFT_ITEM_ID) & 15;
	return type;
}

InputMode getInputMode() {
	int id = getItemId();
	if (id == ITEM_JULIA) return getJuliaInputMode();
	if (id == ITEM_EXPONENT) return getExponentInputMode();
	if (id == ITEM_JULIA_TO_EXPONENT) return getJuliaToExponentInputMode();
	return getRegularInputMode();
}