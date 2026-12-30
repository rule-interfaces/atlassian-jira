import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewTrigger: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("ruleKey")
        public var ruleKey: String?

        public init(id: String? = nil, ruleKey: String? = nil) {
            self.id = id
            self.ruleKey = ruleKey
        }
    }
}
