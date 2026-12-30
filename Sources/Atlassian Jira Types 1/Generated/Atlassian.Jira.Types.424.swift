public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionQuestionOption: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var label: String?

        public init(description: String? = nil, id: String? = nil, label: String? = nil) {
            self.description = description
            self.id = id
            self.label = label
        }
    }
}
