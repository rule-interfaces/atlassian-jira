public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.StatusesStep {
    public struct ProjectStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
        package let projectId: String
    }
}

extension Atlassian.Jira.Path.StatusesStep {
    public func project(_ projectId: String) -> Atlassian.Jira.Path.StatusesStep.ProjectStep { .init(contract: contract, statusId: statusId, projectId: projectId) }
}
