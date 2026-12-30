import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var bulk: Atlassian.Jira.Path.User.Bulk { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Bulk {
    public func list(
        accountId: [String],
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        username: [String]? = nil,
        key: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserPage {
        try await self.contract.user.bulk.list(AtlassianJiraContracts4.User.Bulk.Request.ListQuery(accountId: accountId, startAt: startAt, maxResults: maxResults, username: username, key: key))
    }
}
