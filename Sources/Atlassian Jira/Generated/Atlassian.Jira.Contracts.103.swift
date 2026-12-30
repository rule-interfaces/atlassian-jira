public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep.Agents.SessionsStep {
    public struct Repositories: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let conversationId: String
    }
}

extension Atlassian.Jira.Path.IssueStep.Agents.SessionsStep {
    public var repositories: Atlassian.Jira.Path.IssueStep.Agents.SessionsStep.Repositories { .init(contract: contract, issueIdOrKey: issueIdOrKey, conversationId: conversationId) }
}

extension Atlassian.Jira.Path.IssueStep.Agents.SessionsStep.Repositories {
    public func get(repositorySearch: String? = nil, selectedRepositoryId: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AgentSessionRepositories {
        try await self.contract.issue.agents.sessions.repositories.get(
            issueIdOrKey: self.issueIdOrKey,
            conversationId: self.conversationId,
            AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Request.GetQuery(repositorySearch: repositorySearch, selectedRepositoryId: selectedRepositoryId)
        )
    }
}
