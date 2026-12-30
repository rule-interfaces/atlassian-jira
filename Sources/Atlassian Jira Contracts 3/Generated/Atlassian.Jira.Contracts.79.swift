public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolution: Resolution.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts3.Resolution.Default { get }
            var move: AtlassianJiraContracts3.Resolution.Move { get }
            var search: AtlassianJiraContracts3.Resolution.Search { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Resolution]
            func create(_ request: AtlassianJiraContracts3.Resolution.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ResolutionId
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Resolution
            func update(id: String, _ request: AtlassianJiraContracts3.Resolution.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(
                id: String,
                _ query: AtlassianJiraContracts3.Resolution.Request.DeleteQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts3.Resolution: HTTP.Interface {}

extension AtlassianJiraContracts3.Resolution.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/resolution"
    }
}

extension AtlassianJiraContracts3.Resolution.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/resolution"
        HTTP.Body.json(AtlassianJiraContracts3.Resolution.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Resolution.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/resolution/search")
        "rest/api/3/resolution"
        \.id
    }
}

extension AtlassianJiraContracts3.Resolution.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/resolution/default", "rest/api/3/resolution/move")
        "rest/api/3/resolution"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Resolution.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Resolution.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/resolution"
        \.id
        HTTP.Query.form(AtlassianJiraContracts3.Resolution.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts3.Resolution {
    public enum Request {}
}

extension AtlassianJiraContracts3.Resolution.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String, description: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.description = description
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Resolution.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String, description: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.description = description
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Resolution.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("replaceWith")
        public var replaceWith: String

        public init(replaceWith: String) {
            self.replaceWith = replaceWith
        }
    }
}
