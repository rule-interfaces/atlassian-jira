import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Priority {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priority {
    public var `default`: Atlassian.Jira.Path.Priority.Default { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priority.Default {
    public func set(id: String) async throws(Atlassian.Jira.Failure) { try await self.contract.priority.`default`.set(AtlassianJiraContracts3.Priority.Default.Request.Set(id: id)) }
}
