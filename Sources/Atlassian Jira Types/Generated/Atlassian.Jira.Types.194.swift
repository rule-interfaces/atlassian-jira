public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingsByIssueTypeOverride: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String?
        @Named("statusMappings")
        public var statusMappings: [Atlassian.Jira.WorkflowAssociationStatusMapping]?

        public init(issueTypeId: String? = nil, statusMappings: [Atlassian.Jira.WorkflowAssociationStatusMapping]? = nil) {
            self.issueTypeId = issueTypeId
            self.statusMappings = statusMappings
        }
    }
}
