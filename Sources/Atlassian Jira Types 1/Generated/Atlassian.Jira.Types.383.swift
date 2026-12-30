import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTrigger: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: String]
        @Named("ruleKey")
        public var ruleKey: String
        public var id: String?

        public init(parameters: [String: String], ruleKey: String, id: String? = nil) {
            self.parameters = parameters
            self.ruleKey = ruleKey
            self.id = id
        }
    }
}
