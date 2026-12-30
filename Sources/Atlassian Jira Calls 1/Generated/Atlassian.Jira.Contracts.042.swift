public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Changelog: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var changelog: Atlassian.Jira.Path.Changelog { .init(contract: contract) }
}
