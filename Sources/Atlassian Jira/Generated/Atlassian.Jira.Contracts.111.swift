public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep {
    public struct Votes: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var votes: Atlassian.Jira.Path.IssueStep.Votes { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Votes {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Votes { try await self.contract.issue.votes.get(issueIdOrKey: self.issueIdOrKey) }

    public func add() async throws(Atlassian.Jira.Failure) { try await self.contract.issue.votes.add(issueIdOrKey: self.issueIdOrKey) }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issue.votes.delete(issueIdOrKey: self.issueIdOrKey) }
}
