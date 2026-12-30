import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulePayload: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: String]?
        @Named("ruleKey")
        public var ruleKey: String?

        public init(parameters: [String: String]? = nil, ruleKey: String? = nil) {
            self.parameters = parameters
            self.ruleKey = ruleKey
        }
    }
}
