public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct PermissionschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: Int64
    }
}

extension Atlassian.Jira.Path {
    public func permissionscheme(_ schemeId: Int64) -> Atlassian.Jira.Path.PermissionschemeStep { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.PermissionschemeStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme {
        try await self.contract.permissionscheme.get(schemeId: self.schemeId, AtlassianJiraContracts3.Permissionscheme.Request.GetQuery(expand: expand))
    }

    public func update(
        _ query: AtlassianJiraContracts3.Permissionscheme.Request.UpdateQuery,
        _ request: AtlassianJiraContracts3.Permissionscheme.Request.Update
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme {
        try await self.contract.permissionscheme.update(schemeId: self.schemeId, query, request)
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.permissionscheme.delete(schemeId: self.schemeId) }
}
