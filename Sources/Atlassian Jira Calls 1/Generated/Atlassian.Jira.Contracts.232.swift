import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Statuses {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Statuses {
    public var search: Atlassian.Jira.Path.Statuses.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Statuses.Search {
    public func callAsFunction(
        projectId: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        searchString: String? = nil,
        statusCategory: String? = nil,
        includeGlobalStatuses: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfStatuses {
        try await self.contract.statuses.search(
            AtlassianJiraContracts4.Statuses.Search.RequestValues.CallAsFunctionQuery(
                projectId: projectId,
                startAt: startAt,
                maxResults: maxResults,
                searchString: searchString,
                statusCategory: statusCategory,
                includeGlobalStatuses: includeGlobalStatuses
            )
        )
    }
}
