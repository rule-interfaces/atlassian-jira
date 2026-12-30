public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var bulk: Atlassian.Jira.Path.Bulk { .init(contract: contract) }
}
