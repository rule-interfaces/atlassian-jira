import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Archive: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var archive: Atlassian.Jira.Path.Issue.Archive { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Archive {
    public func matching(jql: String? = nil) async throws(Atlassian.Jira.Failure) -> String {
        try await self.contract.issue.archive.matching(AtlassianJiraContracts2.Issue.Archive.RequestValues.Matching(jql: jql))
    }

    public func callAsFunction(issueIdsOrKeys: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueArchivalSyncResponse {
        try await self.contract.issue.archive(AtlassianJiraContracts2.Issue.Archive.RequestValues.CallAsFunction(issueIdsOrKeys: issueIdsOrKeys))
    }
}
