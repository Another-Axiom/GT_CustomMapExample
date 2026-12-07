export type GameObject = {
	position: Vec3,
	rotation: Quat,
	scale: Vec3,

	setCollision: (self: GameObject, enabled: boolean) -> (),
	setVisibility: (self: GameObject, enabled: boolean) -> (),
	setActive: (self: GameObject, enabled: boolean) -> (),
	setText: (self: GameObject, text: string) -> (),
	onTouched: (self: GameObject, callback: () -> ()) -> (),
	getVelocity: (self: GameObject) -> Vec3,
	setVelocity: (self: GameObject, velocity: Vec3) -> (),
	setColor: (self: GameObject, color: Vec3) -> (), -- rgb
	clone: (self: GameObject) -> GameObject,
	findChild: (self: GameObject, name: string) -> GameObject,
	destroy: (self: GameObject) -> (),
	findComponent: (self: GameObject, component: string) -> any,
}

declare GameObject: {
	--- Find a GameObject using its name
	findGameObject: (name: string) -> GameObject,
}

export type rayHit = {
	distance: number,
	point: Vec3,
	normal: Vec3,
	object: GameObject?, -- Can be nil
	player: Player?, -- Can be nil
}

declare function rayCast(position: Vec3, direction: Vec3): rayHit?

export type ParticleSystem = {
	play: (self: ParticleSystem) -> (),
	stop: (self: ParticleSystem) -> (),
	clear: (self: ParticleSystem) -> (),
}

export type AudioSource = {
	play: (self: AudioSource) -> (),
	setVolume: (self: AudioSource, volume: number) -> (),
	setLoop: (self: AudioSource, loop: boolean) -> (),
	setPitch: (self: AudioSource, pitch: number) -> (),
	setMinDistance: (self: AudioSource, distance: number) -> (),
	setMaxDistance: (self: AudioSource, distance: number) -> (),
}

export type Light = {
	setColor: (self: Light, color: Vec3) -> (),
	setIntensity: (self: Light, intensity: number) -> (),
	setRange: (self: Light, distance: number) -> (),
}

export type Animator = {
	setSpeed: (self: Animator, speed: number) -> (),
	startPlayback: (self: Animator) -> (),
	stopPlayback: (self: Animator) -> (),
	reset: (self: Animator) -> (),
}
