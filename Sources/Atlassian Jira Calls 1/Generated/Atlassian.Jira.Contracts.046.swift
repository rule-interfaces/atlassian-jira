import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Comment {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Comment {
    public var list: Atlassian.Jira.Path.Comment.List { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Comment.List {
    public func callAsFunction(ids: [Int64], expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CommentPage {
        try await self.contract.comment.list(
            AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunctionQuery(expand: expand),
            AtlassianJiraContracts1.Comment.List.RequestValues.CallAsFunction(ids: ids)
        )
    }
}
