public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Agents.Bulk {
    public struct Invoke: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents.Bulk {
    public var invoke: Atlassian.Jira.Path.Agents.Bulk.Invoke { .init(contract: contract) }
}
