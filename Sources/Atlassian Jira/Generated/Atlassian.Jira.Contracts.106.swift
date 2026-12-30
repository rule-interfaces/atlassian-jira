public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep.Changelog {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep.Changelog {
    public var list: Atlassian.Jira.Path.IssueStep.Changelog.List { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Changelog.List {
    public func callAsFunction(changelogIds: [Int64]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfChangelogs {
        try await self.contract.issue.changelog.list(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Changelog.List.RequestValues.CallAsFunction(changelogIds: changelogIds))
    }
}
