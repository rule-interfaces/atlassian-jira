public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep {
    public struct Watchers: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var watchers: Atlassian.Jira.Path.IssueStep.Watchers { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Watchers {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Watchers { try await self.contract.issue.watchers.get(issueIdOrKey: self.issueIdOrKey) }

    public func add(_ request: String) async throws(Atlassian.Jira.Failure) { try await self.contract.issue.watchers.add(issueIdOrKey: self.issueIdOrKey, request) }

    public func delete(username: String? = nil, accountId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.watchers.delete(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Watchers.Request.DeleteQuery(username: username, accountId: accountId))
    }
}
