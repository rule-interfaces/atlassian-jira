public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FilterStep {
    public struct PermissionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
        package let permissionId: Int64
    }
}

extension Atlassian.Jira.Path.FilterStep {
    public func permission(_ permissionId: Int64) -> Atlassian.Jira.Path.FilterStep.PermissionStep { .init(contract: contract, id: id, permissionId: permissionId) }
}

extension Atlassian.Jira.Path.FilterStep.PermissionStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SharePermission { try await self.contract.filter.permission.get(id: self.id, permissionId: self.permissionId) }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.filter.permission.delete(id: self.id, permissionId: self.permissionId) }
}
