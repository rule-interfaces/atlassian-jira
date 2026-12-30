public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.CommentStep {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let commentId: String
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.CommentStep {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.CommentStep.PropertiesStep { .init(contract: contract, commentId: commentId, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.CommentStep.PropertiesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty {
        try await self.contract.comment.properties.get(commentId: self.commentId, propertyKey: self.propertyKey)
    }

    public func set(_ request: JSON) async throws(Atlassian.Jira.Failure) { _ = try await self.contract.comment.properties.set(commentId: self.commentId, propertyKey: self.propertyKey, request) }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.comment.properties.delete(commentId: self.commentId, propertyKey: self.propertyKey) }

    public func setReply(_ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.comment.properties.set(commentId: self.commentId, propertyKey: self.propertyKey, request)
    }
}
