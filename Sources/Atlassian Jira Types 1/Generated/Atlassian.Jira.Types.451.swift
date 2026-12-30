public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionRule: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var configuration: JSON?

        public init(type: String, configuration: JSON? = nil) {
            self.type = type
            self.configuration = configuration
        }
    }
}
