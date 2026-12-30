public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.WorkflowStatusUpdate]?
        public var workflows: [Atlassian.Jira.WorkflowUpdate]?

        public init(statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil, workflows: [Atlassian.Jira.WorkflowUpdate]? = nil) {
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
