public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct RoleStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path {
    public func role(_ id: Int64) -> Atlassian.Jira.Path.RoleStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.RoleStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole { try await self.contract.role.get(id: self.id) }

    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.role.update(id: self.id, AtlassianJiraContracts3.Role.Request.Update(description: description, name: name))
    }

    public func replace(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.role.replace(id: self.id, AtlassianJiraContracts3.Role.Request.Replace(description: description, name: name))
    }

    public func delete(swap: Int64? = nil) async throws(Atlassian.Jira.Failure) { try await self.contract.role.delete(id: self.id, AtlassianJiraContracts3.Role.Request.DeleteQuery(swap: swap)) }
}
