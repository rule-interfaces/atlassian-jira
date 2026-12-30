import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Users: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var users: Atlassian.Jira.Path.Users { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Users {
    public func list(startAt: Int32? = nil, maxResults: Int32? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.users.list(AtlassianJiraContracts4.Users.Request.ListQuery(startAt: startAt, maxResults: maxResults, expand: expand))
    }
}
