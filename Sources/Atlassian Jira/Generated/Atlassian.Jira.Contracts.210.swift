public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.WorkflowStep {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
    }
}

extension Atlassian.Jira.Path.WorkflowStep {
    public var project: Atlassian.Jira.Path.WorkflowStep.Project { .init(contract: contract, workflowId: workflowId) }
}
