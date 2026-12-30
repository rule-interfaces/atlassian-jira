public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.IssueStep.Agents {
    public struct Sessions: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep.Agents {
    public var sessions: Atlassian.Jira.Path.IssueStep.Agents.Sessions { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}
