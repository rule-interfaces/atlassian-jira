public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.WorkflowStep {
    public struct ProjectStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
        package let projectId: Int64
    }
}

extension Atlassian.Jira.Path.WorkflowStep {
    public func project(_ projectId: Int64) -> Atlassian.Jira.Path.WorkflowStep.ProjectStep { .init(contract: contract, workflowId: workflowId, projectId: projectId) }
}
