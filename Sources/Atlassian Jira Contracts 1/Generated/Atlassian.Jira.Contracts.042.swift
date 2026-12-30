public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts1.Comment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func list(commentId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys
            func get(commentId: String, propertyKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty
            func set(commentId: String, propertyKey: String, _ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(commentId: String, propertyKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Comment.Properties: HTTP.Interface {}

extension AtlassianJiraContracts1.Comment.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/comment"
        \.commentId
        "properties"
    }
}

extension AtlassianJiraContracts1.Comment.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/comment"
        \.commentId
        "properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts1.Comment.Properties.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/comment"
        \.commentId
        "properties"
        \.propertyKey
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Comment.Properties.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/comment"
        \.commentId
        "properties"
        \.propertyKey
    }
}
