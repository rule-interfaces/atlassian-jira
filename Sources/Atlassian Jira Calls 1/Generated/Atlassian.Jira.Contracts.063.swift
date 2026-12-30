public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Dashboard: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var dashboard: Atlassian.Jira.Path.Dashboard { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Dashboard {
    public func list(
        filter: AtlassianJiraContracts1.Dashboard.Request.ListQuery.Filter? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfDashboards {
        try await self.contract.dashboard.list(AtlassianJiraContracts1.Dashboard.Request.ListQuery(filter: filter, startAt: startAt, maxResults: maxResults))
    }

    public func create(
        editPermissions: [Atlassian.Jira.SharePermission],
        name: String,
        sharePermissions: [Atlassian.Jira.SharePermission],
        extendAdminPermissions: Bool? = nil,
        description: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard {
        try await self.contract.dashboard.create(
            AtlassianJiraContracts1.Dashboard.Request.CreateQuery(extendAdminPermissions: extendAdminPermissions),
            AtlassianJiraContracts1.Dashboard.Request.Create(editPermissions: editPermissions, name: name, sharePermissions: sharePermissions, description: description)
        )
    }
}
