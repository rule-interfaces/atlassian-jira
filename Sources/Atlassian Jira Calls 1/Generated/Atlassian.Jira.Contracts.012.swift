public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.App.Field {
    public struct Context: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.App.Field {
    public var context: Atlassian.Jira.Path.App.Field.Context { .init(contract: contract) }
}
