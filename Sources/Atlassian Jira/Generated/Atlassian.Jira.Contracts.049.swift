public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.CommentStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let commentId: String
    }
}

extension Atlassian.Jira.Path.CommentStep {
    public var properties: Atlassian.Jira.Path.CommentStep.Properties { .init(contract: contract, commentId: commentId) }
}

extension Atlassian.Jira.Path.CommentStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys { try await self.contract.comment.properties.list(commentId: self.commentId) }
}
