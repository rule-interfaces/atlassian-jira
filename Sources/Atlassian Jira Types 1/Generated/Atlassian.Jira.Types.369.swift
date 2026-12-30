public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleConfiguration: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var disabled: Bool?
        public var tag: String?

        public init(value: String, disabled: Bool? = nil, tag: String? = nil) {
            self.value = value
            self.disabled = disabled
            self.tag = tag
        }
    }
}
