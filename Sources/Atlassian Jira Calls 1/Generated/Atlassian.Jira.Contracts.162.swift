import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Permissions: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var permissions: Atlassian.Jira.Path.Permissions { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Permissions {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Permissions { try await self.contract.permissions.get() }
}
