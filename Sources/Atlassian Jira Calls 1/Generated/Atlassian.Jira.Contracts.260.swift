import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Permission {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Permission {
    public var search: Atlassian.Jira.Path.User.Permission.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Permission.Search {
    public func callAsFunction(
        permissions: String,
        query: String? = nil,
        username: String? = nil,
        accountId: String? = nil,
        issueKey: String? = nil,
        projectKey: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.user.permission.search(
            AtlassianJiraContracts4.User.Permission.Search.RequestValues.CallAsFunctionQuery(
                permissions: permissions,
                query: query,
                username: username,
                accountId: accountId,
                issueKey: issueKey,
                projectKey: projectKey,
                startAt: startAt,
                maxResults: maxResults
            )
        )
    }
}
