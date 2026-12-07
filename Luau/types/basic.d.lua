-- Forward declaration of Quat and Vec3
export type Quat = {
	x: number,
	y: number,
	z: number,
	w: number,

	__mul: (self: Quat, rhr: Quat) -> Quat,
	__eq: (self: Quat, rhr: Quat) -> boolean,
	__tostring: (self: Quat) -> string,

	--- Convert a Quaternion into floating-point Euler angles (in degrees).
	euler: (self: Quat) -> Vec3,
	--- Get the up direction (Y axis) after it has been rotated by this Quaternion.
	getUpVector: (self: Quat) -> Vec3,
}

export type Vec3 = {
	x: number,
	y: number,
	z: number,

	__mul: (self: Vec3, rhr: number) -> Vec3,
	__add: (self: Vec3, rhr: Vec3) -> Vec3,
	__sub: (self: Vec3, rhr: Vec3) -> Vec3,
	__div: (self: Vec3, rhr: number) -> Vec3,
	__unm: (self: Vec3) -> Vec3,
	__len: (self: Vec3) -> number,
	__eq: (self: Vec3, rhr: Vec3) -> boolean,
	__tostring: (self: Vec3) -> string,

	--- Dot product of two vectors
	dot: (self: Vec3, rhr: Vec3) -> number,
	--- Cross product of two vectors
	cross: (self: Vec3, rhr: Vec3) -> Vec3,

	--- Project self onto rhr
	projectOnTo: (self: Vec3, rhr: Vec3) -> Vec3,
	--- Magnitude of the vector
	length: (self: Vec3) -> number,
	--- Squared magnitude of the vector
	squaredLength: (self: Vec3) -> number,
	--- Creates a unit vector of length 1
	normalize: (self: Vec3) -> Vec3,
	--- Returns a unit length copy of the vector
	getSafeNormal: (self: Vec3) -> Vec3,
	--- Linearly interpolate between self and other by 0 <= t <= 1
	lerp: (self: Vec3, other: Vec3, t: number) -> Vec3,
	--- Distance between self and other
	distance: (self: Vec3, other: Vec3) -> number,
}

declare Vec3: {
	--- Construct a new vector (x,y,z)
	new: (x: number, y: number, z: number) -> Vec3,
	--- Calculate the dot product of two vectors.
	dot: (lhs: Vec3, rhs: Vec3) -> number,
	--- Calculate the cross product of two vectors.
	cross: (lhs: Vec3, rhs: Vec3) -> Vec3,
	--- Linearly interpolate between a and b by 0 <= t <= 1
	lerp: (a: Vec3, b: Vec3, t: number) -> Vec3,
	distance: (a: Vec3, b: Vec3) -> number,
	rotate: (a: Vec3, b: Quat) -> Vec3,
	--- Checks component-wise equality with a tolerance value, 0.0001 used if not specified
	nearlyEqual: (a: Vec3, b: Vec3, t: number) -> boolean,
}

--- Quaternions
declare Quat: {
	--- Construct a new quaternion (x,y,z,w)
	new: (x: number, y: number, z: number, w: number) -> Quat,
	--- Convert a (roll, pitch, yaw) to a quaternion
	fromEuler: (roll: number, pitch: number, yaw: number) -> Quat,
	--- Create a quaternion from a forward direction, with global up as the reference up
	fromDirection: (direction: Vec3) -> Quat,
}

export type RState = {
	isQuest: boolean,
	fps: number,
	isPrivate: boolean,
	code: string,
}

declare Room: RState
declare InRoom: boolean

--- Log a message to the console using the default log level.
declare function print(message: any)

declare function emitEvent(eventName: string, data: {any}) -- Emits event to other players only
declare function playSound(idx: number, position: Vec3, vol: number) -- Plays a sound at the given position
declare function startVibration(leftHand: boolean, strength: number, duration: number)
declare function dataSave(data: {any})
declare function dataLoad(): {any}
