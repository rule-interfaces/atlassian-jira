public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Redact {
    public struct Status: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Redact {
    public var status: Atlassian.Jira.Path.Redact.Status { .init(contract: contract) }
}
