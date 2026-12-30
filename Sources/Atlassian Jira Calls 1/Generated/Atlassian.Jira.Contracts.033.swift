public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Bulk {
    public struct Issues: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk {
    public var issues: Atlassian.Jira.Path.Bulk.Issues { .init(contract: contract) }
}
