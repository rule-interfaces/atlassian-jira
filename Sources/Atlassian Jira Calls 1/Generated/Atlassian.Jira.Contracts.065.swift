public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Dashboard.Bulk {
    public struct Edit: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Dashboard.Bulk {
    public var edit: Atlassian.Jira.Path.Dashboard.Bulk.Edit { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Dashboard.Bulk.Edit {
    public func callAsFunction(
        action: AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction.Action,
        entityIds: [Int64],
        changeOwnerDetails: Atlassian.Jira.BulkChangeOwnerDetails? = nil,
        extendAdminPermissions: Bool? = nil,
        permissionDetails: Atlassian.Jira.PermissionDetails? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkEditShareableEntityResponse {
        try await self.contract.dashboard.bulk.edit(
            AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction(
                action: action,
                entityIds: entityIds,
                changeOwnerDetails: changeOwnerDetails,
                extendAdminPermissions: extendAdminPermissions,
                permissionDetails: permissionDetails
            )
        )
    }
}
