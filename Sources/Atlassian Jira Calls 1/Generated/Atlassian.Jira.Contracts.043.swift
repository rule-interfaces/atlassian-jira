import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Changelog {
    public struct Bulkfetch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Changelog {
    public var bulkfetch: Atlassian.Jira.Path.Changelog.Bulkfetch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Changelog.Bulkfetch {
    public func callAsFunction(
        issueIdsOrKeys: [String],
        fieldIds: [String]? = nil,
        maxResults: Int32? = nil,
        nextPageToken: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkChangelogResponse {
        try await self.contract.changelog.bulkfetch(
            AtlassianJiraContracts1.Changelog.Bulkfetch.RequestValues.CallAsFunction(issueIdsOrKeys: issueIdsOrKeys, fieldIds: fieldIds, maxResults: maxResults, nextPageToken: nextPageToken)
        )
    }
}
