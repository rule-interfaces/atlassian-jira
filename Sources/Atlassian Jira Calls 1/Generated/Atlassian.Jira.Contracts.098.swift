public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Groups: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var groups: Atlassian.Jira.Path.Groups { .init(contract: contract) }
}
