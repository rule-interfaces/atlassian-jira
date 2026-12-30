import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionRepositoriesAgent: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String?

        public init(agentId: String? = nil) {
            self.agentId = agentId
        }
    }
}
