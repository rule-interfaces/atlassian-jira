public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Field {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Field {
    public var search: Atlassian.Jira.Path.Field.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Field.Search {
    public func callAsFunction(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        type: [AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery.TypeValue]? = nil,
        id: [String]? = nil,
        query: String? = nil,
        orderBy: String? = nil,
        expand: String? = nil,
        projectIds: [Int64]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldPage {
        try await self.contract.field.search(
            AtlassianJiraContracts1.Field.Search.RequestValues.CallAsFunctionQuery(
                startAt: startAt,
                maxResults: maxResults,
                type: type,
                id: id,
                query: query,
                orderBy: orderBy,
                expand: expand,
                projectIds: projectIds
            )
        )
    }
}
