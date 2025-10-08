const BoolPersist PERSIST_IS_INITIALIZED = BoolPersist(ivec2(0, 0));

const FloatPersist PERSIST_LAST_GAME_TIME = FloatPersist(ivec2(1, 0));

const Vec6Persist PERSIST_POSITION = Vec6Persist(ivec2(2, 0), ivec2(1, 0));
const Vec6Persist PERSIST_VELOCITY = Vec6Persist(ivec2(8, 0), ivec2(1, 0));

const FloatPersist PERSIST_ZOOM = FloatPersist(ivec2(14, 0));
const FloatPersist PERSIST_ZOOM_VELOCITY = FloatPersist(ivec2(15, 0));

const FloatPersist PERSIST_ROTATION_VELOCITY = FloatPersist(ivec2(16, 0));

const FloatPersist PERSIST_SPEED_SCALE = FloatPersist(ivec2(17, 0));

const Mat6Persist PERSIST_ORIENTATION_MATRIX = Mat6Persist(ivec2(18, 0), ivec2(1, 0));
