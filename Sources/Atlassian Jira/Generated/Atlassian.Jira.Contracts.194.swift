public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path {
    public struct StatusesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
    }
}

extension Atlassian.Jira.Path {
    public func statuses(_ statusId: String) -> Atlassian.Jira.Path.StatusesStep { .init(contract: contract, statusId: statusId) }
}
