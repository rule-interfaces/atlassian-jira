public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Dashboard {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Dashboard {
    public var search: Atlassian.Jira.Path.Dashboard.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Dashboard.Search {
    public func callAsFunction(
        dashboardName: String? = nil,
        accountId: String? = nil,
        owner: String? = nil,
        groupname: String? = nil,
        groupId: String? = nil,
        projectId: Int64? = nil,
        orderBy: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        status: AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery.Status? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardPage {
        try await self.contract.dashboard.search(
            AtlassianJiraContracts1.Dashboard.Search.RequestValues.CallAsFunctionQuery(
                dashboardName: dashboardName,
                accountId: accountId,
                owner: owner,
                groupname: groupname,
                groupId: groupId,
                projectId: projectId,
                orderBy: orderBy,
                startAt: startAt,
                maxResults: maxResults,
                status: status,
                expand: expand
            )
        )
    }
}
