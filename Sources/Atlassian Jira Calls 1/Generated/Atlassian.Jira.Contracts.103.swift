import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct InvalidJqlsAccessLog: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var invalidJqlsAccessLog: Atlassian.Jira.Path.InvalidJqlsAccessLog { .init(contract: contract) }
}

extension Atlassian.Jira.Path.InvalidJqlsAccessLog {
    public func list(userAccountId: String? = nil, nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AuditPage {
        try await self.contract.invalidJqlsAccessLog.list(
            AtlassianJiraContracts2.InvalidJqlsAccessLog.Request.ListQuery(userAccountId: userAccountId, nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
