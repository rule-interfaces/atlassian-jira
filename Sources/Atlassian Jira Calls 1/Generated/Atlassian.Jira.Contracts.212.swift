import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Resolution {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Resolution {
    public var `default`: Atlassian.Jira.Path.Resolution.Default { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Resolution.Default {
    public func set(id: String) async throws(Atlassian.Jira.Failure) { try await self.contract.resolution.`default`.set(AtlassianJiraContracts3.Resolution.Default.Request.Set(id: id)) }
}
