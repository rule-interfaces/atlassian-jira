public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.App {
    public struct Field: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.App {
    public var field: Atlassian.Jira.Path.App.Field { .init(contract: contract) }
}
