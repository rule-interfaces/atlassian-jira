public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct DashboardStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let dashboardId: String
    }
}

extension Atlassian.Jira.Path {
    public func dashboard(_ dashboardId: String) -> Atlassian.Jira.Path.DashboardStep { .init(contract: contract, dashboardId: dashboardId) }
}

extension Atlassian.Jira.Path.DashboardStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard { try await self.contract.dashboard.get(dashboardId: self.dashboardId) }

    public func update(
        editPermissions: [Atlassian.Jira.SharePermission],
        name: String,
        sharePermissions: [Atlassian.Jira.SharePermission],
        extendAdminPermissions: Bool? = nil,
        description: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard {
        try await self.contract.dashboard.update(
            dashboardId: self.dashboardId,
            AtlassianJiraContracts1.Dashboard.Request.UpdateQuery(extendAdminPermissions: extendAdminPermissions),
            AtlassianJiraContracts1.Dashboard.Request.Update(editPermissions: editPermissions, name: name, sharePermissions: sharePermissions, description: description)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.dashboard.delete(dashboardId: self.dashboardId) }

    public func copy(
        editPermissions: [Atlassian.Jira.SharePermission],
        name: String,
        sharePermissions: [Atlassian.Jira.SharePermission],
        extendAdminPermissions: Bool? = nil,
        description: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard {
        try await self.contract.dashboard.copy(
            dashboardId: self.dashboardId,
            AtlassianJiraContracts1.Dashboard.Request.CopyQuery(extendAdminPermissions: extendAdminPermissions),
            AtlassianJiraContracts1.Dashboard.Request.Copy(editPermissions: editPermissions, name: name, sharePermissions: sharePermissions, description: description)
        )
    }
}
