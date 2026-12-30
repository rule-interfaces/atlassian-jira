public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.App.Field.Context {
    public struct Configuration: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.App.Field.Context {
    public var configuration: Atlassian.Jira.Path.App.Field.Context.Configuration { .init(contract: contract) }
}
