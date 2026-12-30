import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Issue {
    public struct Watching: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var watching: Atlassian.Jira.Path.Issue.Watching { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Watching {
    public func check(issueIds: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkIssueIsWatching {
        try await self.contract.issue.watching.check(AtlassianJiraContracts2.Issue.Watching.Request.Check(issueIds: issueIds))
    }
}
