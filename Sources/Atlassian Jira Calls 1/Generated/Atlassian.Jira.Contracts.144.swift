public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Jql {
    public struct Function: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var function: Atlassian.Jira.Path.Jql.Function { .init(contract: contract) }
}
