import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyApplicationViolation: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String?
        @Named("entityName")
        public var entityName: String?
        @Named("entityType")
        public var entityType: String?
        @Named("remediationHint")
        public var remediationHint: String?
        @Named("ruleTypeId")
        public var ruleTypeId: String?

        public init(entityId: String? = nil, entityName: String? = nil, entityType: String? = nil, remediationHint: String? = nil, ruleTypeId: String? = nil) {
            self.entityId = entityId
            self.entityName = entityName
            self.entityType = entityType
            self.remediationHint = remediationHint
            self.ruleTypeId = ruleTypeId
        }
    }
}
