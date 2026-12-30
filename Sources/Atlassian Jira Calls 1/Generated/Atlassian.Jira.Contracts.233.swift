public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Task: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var task: Atlassian.Jira.Path.Task { .init(contract: contract) }
}
