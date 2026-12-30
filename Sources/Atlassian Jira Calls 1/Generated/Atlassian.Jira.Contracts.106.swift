import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.Issue {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var bulk: Atlassian.Jira.Path.Issue.Bulk { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Bulk {
    public func create(
        notifyUsers: Bool? = nil,
        issueUpdates: [Atlassian.Jira.IssueUpdateDetails]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreatedIssues {
        try await self.contract.issue.bulk.create(
            AtlassianJiraContracts2.Issue.Bulk.Request.CreateQuery(notifyUsers: notifyUsers),
            AtlassianJiraContracts2.Issue.Bulk.Request.Create(issueUpdates: issueUpdates, additional: additional)
        )
    }
}
