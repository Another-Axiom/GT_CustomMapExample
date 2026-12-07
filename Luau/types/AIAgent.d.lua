export type AIAgent = {
	entityID: number,
	agentPosition: Vec3,
	agentRotation: Quat,

	__toString: (self: AIAgent) -> string,
	setDestination: (self: AIAgent, destination: Vec3) -> (),
	destroyAgent: (self: AIAgent) -> (),
	playAgentAnimation: (self: AIAgent, animationStateName: string) -> (),
	getTargetPlayer: (self: AIAgent) -> number,
	setTargetPlayer: (self: AIAgent, playerID: number) -> (),
}

declare AIAgent: {
	getAIAgentByEntityID: (id: number) -> AIAgent,
	findPrePlacedAIAgentByID: (id: number) -> AIAgent,
	spawnAIAgent: (agentTypeID: number, position: Vec3, rotation: Quat) -> AIAgent,
}

declare AIAgents: {AIAgent}
