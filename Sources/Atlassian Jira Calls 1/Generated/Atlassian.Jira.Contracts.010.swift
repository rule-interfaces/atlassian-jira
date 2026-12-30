public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct App: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var app: Atlassian.Jira.Path.App { .init(contract: contract) }
}
