public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowElementReference: Hashable, Sendable, JSON.Coded {
        @Named("propertyKey")
        public var propertyKey: String?
        @Named("ruleId")
        public var ruleId: String?
        @Named("statusMappingReference")
        public var statusMappingReference: Atlassian.Jira.ProjectAndIssueTypePair?
        @Named("statusReference")
        public var statusReference: String?
        @Named("transitionId")
        public var transitionId: String?

        public init(
            propertyKey: String? = nil,
            ruleId: String? = nil,
            statusMappingReference: Atlassian.Jira.ProjectAndIssueTypePair? = nil,
            statusReference: String? = nil,
            transitionId: String? = nil
        ) {
            self.propertyKey = propertyKey
            self.ruleId = ruleId
            self.statusMappingReference = statusMappingReference
            self.statusReference = statusReference
            self.transitionId = transitionId
        }
    }
}
