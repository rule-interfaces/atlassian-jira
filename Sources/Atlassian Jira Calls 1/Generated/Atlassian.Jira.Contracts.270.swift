import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Users {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Users {
    public var search: Atlassian.Jira.Path.Users.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Users.Search {
    public func callAsFunction(startAt: Int32? = nil, maxResults: Int32? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.users.search(AtlassianJiraContracts4.Users.Search.RequestValues.CallAsFunctionQuery(startAt: startAt, maxResults: maxResults, expand: expand))
    }
}
