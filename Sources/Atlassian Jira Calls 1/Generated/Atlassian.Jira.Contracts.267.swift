import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Viewissue {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Viewissue {
    public var search: Atlassian.Jira.Path.User.Viewissue.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Viewissue.Search {
    public func callAsFunction(
        query: String? = nil,
        username: String? = nil,
        accountId: String? = nil,
        issueKey: String? = nil,
        projectKey: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.user.viewissue.search(
            AtlassianJiraContracts4.User.Viewissue.Search.RequestValues.CallAsFunctionQuery(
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
