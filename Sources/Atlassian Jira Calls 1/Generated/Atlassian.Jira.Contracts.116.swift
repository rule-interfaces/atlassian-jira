import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Unarchive: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var unarchive: Atlassian.Jira.Path.Issue.Unarchive { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Unarchive {
    public func callAsFunction(issueIdsOrKeys: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueArchivalSyncResponse {
        try await self.contract.issue.unarchive(AtlassianJiraContracts2.Issue.Unarchive.RequestValues.CallAsFunction(issueIdsOrKeys: issueIdsOrKeys))
    }
}
