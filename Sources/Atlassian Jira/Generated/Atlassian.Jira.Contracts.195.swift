public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.StatusesStep {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
    }
}

extension Atlassian.Jira.Path.StatusesStep {
    public var project: Atlassian.Jira.Path.StatusesStep.Project { .init(contract: contract, statusId: statusId) }
}
