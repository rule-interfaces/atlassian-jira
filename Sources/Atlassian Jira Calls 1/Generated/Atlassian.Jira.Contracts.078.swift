import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Field.Search {
    public struct Trashed: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Field.Search {
    public var trashed: Atlassian.Jira.Path.Field.Search.Trashed { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Field.Search.Trashed {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [String]? = nil,
        query: String? = nil,
        expand: String? = nil,
        orderBy: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldPage {
        try await self.contract.field.search.trashed.list(
            AtlassianJiraContracts1.Field.Search.Trashed.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, query: query, expand: expand, orderBy: orderBy)
        )
    }
}
