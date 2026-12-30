public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Settings: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var settings: Atlassian.Jira.Path.Settings { .init(contract: contract) }
}
