import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRuleConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("ruleKey")
        public var ruleKey: String
        public var id: String?
        public var parameters: [String: String]?

        public init(ruleKey: String, id: String? = nil, parameters: [String: String]? = nil) {
            self.ruleKey = ruleKey
            self.id = id
            self.parameters = parameters
        }
    }
}
