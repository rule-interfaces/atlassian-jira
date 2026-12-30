public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Config: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var config: Atlassian.Jira.Path.Config { .init(contract: contract) }
}
