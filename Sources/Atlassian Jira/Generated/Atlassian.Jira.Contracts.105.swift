public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep {
    public struct Changelog: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var changelog: Atlassian.Jira.Path.IssueStep.Changelog { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Changelog {
    public func get(startAt: Int32? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ChangelogPage {
        try await self.contract.issue.changelog.get(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Changelog.Request.GetQuery(startAt: startAt, maxResults: maxResults))
    }
}
