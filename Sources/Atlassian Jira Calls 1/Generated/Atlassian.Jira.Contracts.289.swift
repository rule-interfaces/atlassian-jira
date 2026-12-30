import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflows {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var search: Atlassian.Jira.Path.Workflows.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Search {
    public func callAsFunction(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        expand: String? = nil,
        queryString: String? = nil,
        orderBy: String? = nil,
        scope: String? = nil,
        isActive: Bool? = nil,
        projectId: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSearchResponse {
        try await self.contract.workflows.search(
            AtlassianJiraContracts4.Workflows.Search.RequestValues.CallAsFunctionQuery(
                startAt: startAt,
                maxResults: maxResults,
                expand: expand,
                queryString: queryString,
                orderBy: orderBy,
                scope: scope,
                isActive: isActive,
                projectId: projectId
            )
        )
    }
}
