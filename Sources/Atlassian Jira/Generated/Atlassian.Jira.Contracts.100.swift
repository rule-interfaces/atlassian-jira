public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.IssueStep {
    public struct Agents: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var agents: Atlassian.Jira.Path.IssueStep.Agents { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}
