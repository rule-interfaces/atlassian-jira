public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986
public import JSON

extension Atlassian.Jira.Path.PermissionschemeStep {
    public struct Permission: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: Int64
    }
}

extension Atlassian.Jira.Path.PermissionschemeStep {
    public var permission: Atlassian.Jira.Path.PermissionschemeStep.Permission { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.PermissionschemeStep.Permission {
    public func list(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrants {
        try await self.contract.permissionscheme.permission.list(schemeId: self.schemeId, AtlassianJiraContracts3.Permissionscheme.Permission.Request.ListQuery(expand: expand))
    }

    public func create(
        expand: String? = nil,
        holder: Atlassian.Jira.PermissionHolder? = nil,
        id: Int64? = nil,
        permission: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrant {
        try await self.contract.permissionscheme.permission.create(
            schemeId: self.schemeId,
            AtlassianJiraContracts3.Permissionscheme.Permission.Request.CreateQuery(expand: expand),
            AtlassianJiraContracts3.Permissionscheme.Permission.Request.Create(holder: holder, id: id, permission: permission, self: _self, additional: additional)
        )
    }
}
