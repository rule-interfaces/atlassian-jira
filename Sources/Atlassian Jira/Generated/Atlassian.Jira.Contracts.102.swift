public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.IssueStep.Agents {
    public struct SessionsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let conversationId: String
    }
}

extension Atlassian.Jira.Path.IssueStep.Agents {
    public func sessions(_ conversationId: String) -> Atlassian.Jira.Path.IssueStep.Agents.SessionsStep { .init(contract: contract, issueIdOrKey: issueIdOrKey, conversationId: conversationId) }
}
