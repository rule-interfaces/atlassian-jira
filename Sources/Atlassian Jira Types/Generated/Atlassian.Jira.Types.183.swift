public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCreateResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.JiraWorkflowStatus]?
        public var workflows: [Atlassian.Jira.JiraWorkflow]?

        public init(statuses: [Atlassian.Jira.JiraWorkflowStatus]? = nil, workflows: [Atlassian.Jira.JiraWorkflow]? = nil) {
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
