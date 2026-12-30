public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Expression: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var expression: Atlassian.Jira.Path.Expression { .init(contract: contract) }
}
