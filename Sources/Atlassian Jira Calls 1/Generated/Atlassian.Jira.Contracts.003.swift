public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Agents {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents {
    public var bulk: Atlassian.Jira.Path.Agents.Bulk { .init(contract: contract) }
}
