export type Player = {
	playerID: number, -- Actor Number
	playerName: string, -- Name when they join the room
	playerMaterial: number, -- Used to show things like tag state, frozen, lava monkey etc.
	isMasterClient: boolean, -- True when they are the master client
	velocity: Vec3,
	bodyPosition: Vec3,
	isPCVR: boolean,
	leftHandPosition: Vec3,
	rightHandPosition: Vec3,
	leftHandRotation: Quat,
	rightHandRotation: Quat,
	headRotation: Quat,
	isInVStump: boolean,
	isEntityAuthority: boolean,
}

export type PSettings = {
	maxJumpSpeed: number, -- Between 0 and 100
	jumpMultiplier: number, -- Between 0 and 100
}

declare PSettings: {}

declare Player: {
	getPlayerByID: (id: string) -> Player,
}

declare Players: {Player}
declare LocalPlayer: Player
declare PlayerSettings: PSettings

export type PInput = {
	leftXAxis: number,
	rightXAxis: number,
	leftYAxis: number,
	rightYAxis: number,
	leftTrigger: number,
	rightTrigger: number,
	leftGrip: number,
	rightGrip: number,
	leftPrimaryButton: boolean,
	rightPrimaryButton: boolean,
	leftSecondaryButton: boolean,
	rightSecondaryButton: boolean,
}

declare PlayerInput: PInput

declare function setPlayerVelocity(velocity: Vec3)
declare function setPlayerPosition(position: Vec3, keepVelocity: boolean)
