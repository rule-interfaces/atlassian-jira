import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var search: Atlassian.Jira.Path.User.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Search {
    public func callAsFunction(
        query: String? = nil,
        username: String? = nil,
        accountId: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil,
        property: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.user.search(
            AtlassianJiraContracts4.User.Search.RequestValues.CallAsFunctionQuery(query: query, username: username, accountId: accountId, startAt: startAt, maxResults: maxResults, property: property)
        )
    }
}
