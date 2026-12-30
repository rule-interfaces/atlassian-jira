public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.JiraWorkflowPreviewStatus]?
        public var workflows: [Atlassian.Jira.WorkflowPreview]?

        public init(statuses: [Atlassian.Jira.JiraWorkflowPreviewStatus]? = nil, workflows: [Atlassian.Jira.WorkflowPreview]? = nil) {
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
