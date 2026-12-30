public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Bulk {
    public struct Queue: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk {
    public var queue: Atlassian.Jira.Path.Bulk.Queue { .init(contract: contract) }
}
