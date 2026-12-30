public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.PermissionschemeStep {
    public struct PermissionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: Int64
        package let permissionId: Int64
    }
}

extension Atlassian.Jira.Path.PermissionschemeStep {
    public func permission(_ permissionId: Int64) -> Atlassian.Jira.Path.PermissionschemeStep.PermissionStep { .init(contract: contract, schemeId: schemeId, permissionId: permissionId) }
}

extension Atlassian.Jira.Path.PermissionschemeStep.PermissionStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrant {
        try await self.contract.permissionscheme.permission.get(
            schemeId: self.schemeId,
            permissionId: self.permissionId,
            AtlassianJiraContracts3.Permissionscheme.Permission.Request.GetQuery(expand: expand)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.permissionscheme.permission.delete(schemeId: self.schemeId, permissionId: self.permissionId) }
}
