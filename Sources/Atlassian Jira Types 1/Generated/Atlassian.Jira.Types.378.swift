public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableWorkflowTriggerTypes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var type: String?

        public init(description: String? = nil, name: String? = nil, type: String? = nil) {
            self.description = description
            self.name = name
            self.type = type
        }
    }
}
