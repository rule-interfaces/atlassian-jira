import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User.Assignable {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Assignable {
    public var search: Atlassian.Jira.Path.User.Assignable.Search { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Assignable.Search {
    public func callAsFunction(
        query: String? = nil,
        sessionId: String? = nil,
        username: String? = nil,
        accountId: String? = nil,
        project: String? = nil,
        issueKey: String? = nil,
        issueId: String? = nil,
        startAt: Int32? = nil,
        maxResults: Int32? = nil,
        actionDescriptorId: Int32? = nil,
        recommend: Bool? = nil,
        accountType: [String]? = nil,
        appType: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User] {
        try await self.contract.user.assignable.search(
            AtlassianJiraContracts4.User.Assignable.Search.RequestValues.CallAsFunctionQuery(
                query: query,
                sessionId: sessionId,
                username: username,
                accountId: accountId,
                project: project,
                issueKey: issueKey,
                issueId: issueId,
                startAt: startAt,
                maxResults: maxResults,
                actionDescriptorId: actionDescriptorId,
                recommend: recommend,
                accountType: accountType,
                appType: appType
            )
        )
    }
}
