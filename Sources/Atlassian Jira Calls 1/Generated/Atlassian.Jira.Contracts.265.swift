import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Search.Query {
    public struct Key: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Search.Query {
    public var key: Atlassian.Jira.Path.User.Search.Query.Key { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Search.Query.Key {
    public func list(query: String, startAt: Int64? = nil, maxResult: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserKeyPage {
        try await self.contract.user.search.query.key.list(AtlassianJiraContracts4.User.Search.Query.Key.Request.ListQuery(query: query, startAt: startAt, maxResult: maxResult))
    }
}
