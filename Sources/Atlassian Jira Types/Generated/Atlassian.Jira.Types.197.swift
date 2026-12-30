public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeUpdateRequiredMappingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("statusMappingsByIssueTypes")
        public var statusMappingsByIssueTypes: [Atlassian.Jira.RequiredMappingByIssueType]?
        @Named("statusMappingsByWorkflows")
        public var statusMappingsByWorkflows: [Atlassian.Jira.RequiredMappingByWorkflows]?
        public var statuses: [Atlassian.Jira.StatusMetadata]?
        @Named("statusesPerWorkflow")
        public var statusesPerWorkflow: [Atlassian.Jira.StatusesPerWorkflow]?

        public init(
            statusMappingsByIssueTypes: [Atlassian.Jira.RequiredMappingByIssueType]? = nil,
            statusMappingsByWorkflows: [Atlassian.Jira.RequiredMappingByWorkflows]? = nil,
            statuses: [Atlassian.Jira.StatusMetadata]? = nil,
            statusesPerWorkflow: [Atlassian.Jira.StatusesPerWorkflow]? = nil
        ) {
            self.statusMappingsByIssueTypes = statusMappingsByIssueTypes
            self.statusMappingsByWorkflows = statusMappingsByWorkflows
            self.statuses = statuses
            self.statusesPerWorkflow = statusesPerWorkflow
        }
    }
}
