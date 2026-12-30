import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Role: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var role: Atlassian.Jira.Path.Role { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Role {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectRole] { try await self.contract.role.list() }

    public func create(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.role.create(AtlassianJiraContracts3.Role.Request.Create(description: description, name: name))
    }
}
