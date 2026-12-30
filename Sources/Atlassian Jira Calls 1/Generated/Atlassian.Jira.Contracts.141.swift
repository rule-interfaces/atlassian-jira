public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Jql: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var jql: Atlassian.Jira.Path.Jql { .init(contract: contract) }
}
