public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path {
    public struct CommentStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let commentId: String
    }
}

extension Atlassian.Jira.Path {
    public func comment(_ commentId: String) -> Atlassian.Jira.Path.CommentStep { .init(contract: contract, commentId: commentId) }
}
