public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue.Limit {
    public struct Adf: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue.Limit {
    public var adf: Atlassian.Jira.Path.Issue.Limit.Adf { .init(contract: contract) }
}
