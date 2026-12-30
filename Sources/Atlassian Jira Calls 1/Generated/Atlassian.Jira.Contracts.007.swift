public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Agents {
    public struct Sessions: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Agents {
    public var sessions: Atlassian.Jira.Path.Agents.Sessions { .init(contract: contract) }
}
