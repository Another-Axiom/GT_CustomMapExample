export type GrabbableEntity = {
	entityID: number,
	entityPosition: Vec3,
	entityRotation: Quat,

	__toString: (self: GrabbableEntity) -> string,
	destroyGrabbable: (self: GrabbableEntity) -> (),
}

declare GrabbableEntity: {
	findPrePlacedGrabbableEntityByID: (id: number) -> GrabbableEntity,
	getGrabbableEntityByEntityID: (id: number) -> GrabbableEntity,
	getHoldingActorNumberByEntityID: (id: number) -> GrabbableEntity,
	getHoldingActorNumberByLuauID: (id: number) -> GrabbableEntity,
	spawnGrabbableEntity: (entityTypeID: number, position: Vec3, rotation: Quat) -> GrabbableEntity,
}

declare GrabbableEntities: {GrabbableEntity}
