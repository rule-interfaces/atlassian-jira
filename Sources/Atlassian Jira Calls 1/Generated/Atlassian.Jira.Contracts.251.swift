import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Assignable {
    public struct MultiProjectSearch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Assignable {
    public var multiProjectSearch: Atlassian.Jira.Path.User.Assignable.MultiProjectSearch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Assignable.MultiProjectSearch {
    public func list(
        projectKeys: String,
        query: String? = nil,
        username: String? = nil,
        accountId: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.user.assignable.multiProjectSearch.list(
            AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.Request.ListQuery(
                projectKeys: projectKeys,
                query: query,
                username: username,
                accountId: accountId,
                startAt: startAt,
                maxResults: maxResults
            )
        )
    }
}
