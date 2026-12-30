import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewRuleConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var parameters: [String: String]?
        @Named("ruleKey")
        public var ruleKey: String?

        public init(id: String? = nil, parameters: [String: String]? = nil, ruleKey: String? = nil) {
            self.id = id
            self.parameters = parameters
            self.ruleKey = ruleKey
        }
    }
}
