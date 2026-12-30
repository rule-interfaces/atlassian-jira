public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Dashboard {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Dashboard {
    public var bulk: Atlassian.Jira.Path.Dashboard.Bulk { .init(contract: contract) }
}
