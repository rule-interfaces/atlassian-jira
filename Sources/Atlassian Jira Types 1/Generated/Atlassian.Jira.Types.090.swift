import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatePolicyRule: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var domain: String?
        public var properties: JSON?
        @Named("ruleId")
        public var ruleId: String?
        @Named("ruleTypeId")
        public var ruleTypeId: String?

        public init(description: String? = nil, domain: String? = nil, properties: JSON? = nil, ruleId: String? = nil, ruleTypeId: String? = nil) {
            self.description = description
            self.domain = domain
            self.properties = properties
            self.ruleId = ruleId
            self.ruleTypeId = ruleTypeId
        }
    }
}
