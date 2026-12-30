public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Limit: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var limit: Atlassian.Jira.Path.Issue.Limit { .init(contract: contract) }
}
