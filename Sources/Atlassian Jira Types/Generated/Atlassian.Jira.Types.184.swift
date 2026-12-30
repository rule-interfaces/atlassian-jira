public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCreateRequest: Hashable, Sendable, JSON.Coded {
        public var scope: Atlassian.Jira.WorkflowScope?
        public var statuses: [Atlassian.Jira.WorkflowStatusUpdate]?
        public var workflows: [Atlassian.Jira.WorkflowCreate]?

        public init(scope: Atlassian.Jira.WorkflowScope? = nil, statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil, workflows: [Atlassian.Jira.WorkflowCreate]? = nil) {
            self.scope = scope
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
