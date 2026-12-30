public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.JiraWorkflowStatus]?
        @Named("taskId")
        public var taskId: String?
        public var workflows: [Atlassian.Jira.JiraWorkflow]?

        public init(statuses: [Atlassian.Jira.JiraWorkflowStatus]? = nil, taskId: String? = nil, workflows: [Atlassian.Jira.JiraWorkflow]? = nil) {
            self.statuses = statuses
            self.taskId = taskId
            self.workflows = workflows
        }
    }
}
