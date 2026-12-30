import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Search {
    public struct Query: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Search {
    public var query: Atlassian.Jira.Path.User.Search.Query { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Search.Query {
    public func list(query: String, startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserPage {
        try await self.contract.user.search.query.list(AtlassianJiraContracts4.User.Search.Query.Request.ListQuery(query: query, startAt: startAt, maxResults: maxResults))
    }
}
