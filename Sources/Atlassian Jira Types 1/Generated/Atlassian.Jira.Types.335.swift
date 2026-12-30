import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionModelSelection: Hashable, Sendable, JSON.Coded {
        @Named("defaultModelId")
        public var defaultModelId: String?
        public var options: [Atlassian.Jira.AgentSessionModelOption]?
        public var required: Bool?

        public init(defaultModelId: String? = nil, options: [Atlassian.Jira.AgentSessionModelOption]? = nil, required: Bool? = nil) {
            self.defaultModelId = defaultModelId
            self.options = options
            self.required = required
        }
    }
}
