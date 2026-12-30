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

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remotelink: Remotelink.Interface, Sendable {
        public protocol Interface {
            func get(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Remotelink.Request.GetIssueIdOrKeyQuery
            ) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts2.Issue.Remotelink.Reply.GetIssueIdOrKeyQuery
            func create(
                issueIdOrKey: String,
                _ request: AtlassianJiraContracts2.Issue.Remotelink.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.RemoteIssueLinkIdentifies>
            func delete(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Remotelink.Request.DeleteIssueIdOrKeyQuery) async throws(Atlassian.Jira.Failure)
            func get(issueIdOrKey: String, linkId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.RemoteIssueLink
            func update(issueIdOrKey: String, linkId: String, _ request: AtlassianJiraContracts2.Issue.Remotelink.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(issueIdOrKey: String, linkId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Remotelink.Request.GetIssueIdOrKeyQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Remotelink.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Atlassian.Jira.RemoteIssueLinkIdentifies.Codec>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Atlassian.Jira.RemoteIssueLinkIdentifies.coder)), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/issue/properties/{}")
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Remotelink.Request.DeleteIssueIdOrKeyQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyLinkId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issue/createmeta/{}/issuetypes")
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        \.linkId
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        \.linkId
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Remotelink.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyLinkId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue"
        \.issueIdOrKey
        "remotelink"
        \.linkId
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Remotelink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIssueIdOrKeyQuery: Hashable, Sendable, Form.Coded {
        @Named("globalId")
        public var globalId: String?

        public init(globalId: String? = nil) {
            self.globalId = globalId
        }
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var object: Atlassian.Jira.RemoteObject
        public var application: Atlassian.Jira.Application?
        @Named("globalId")
        public var globalId: String?
        public var relationship: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(object: Atlassian.Jira.RemoteObject, application: Atlassian.Jira.Application? = nil, globalId: String? = nil, relationship: String? = nil, additional: [String: JSON] = [:]) {
            self.object = object
            self.application = application
            self.globalId = globalId
            self.relationship = relationship
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIssueIdOrKeyQuery: Hashable, Sendable, Form.Coded {
        @Named("globalId")
        public var globalId: String

        public init(globalId: String) {
            self.globalId = globalId
        }
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var object: Atlassian.Jira.RemoteObject
        public var application: Atlassian.Jira.Application?
        @Named("globalId")
        public var globalId: String?
        public var relationship: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(object: Atlassian.Jira.RemoteObject, application: Atlassian.Jira.Application? = nil, globalId: String? = nil, relationship: String? = nil, additional: [String: JSON] = [:]) {
            self.object = object
            self.application = application
            self.globalId = globalId
            self.relationship = relationship
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink {
    public enum Reply {}
}

extension AtlassianJiraContracts2.Issue.Remotelink.Reply {
    public enum GetIssueIdOrKeyQuery: Hashable, Sendable, JSON.Coded {
        indirect case list([Atlassian.Jira.RemoteIssueLink])
        indirect case remoteIssueLink(Atlassian.Jira.RemoteIssueLink)
        case other(JSON)
    }
}

extension AtlassianJiraContracts2.Issue.Remotelink.Reply.GetIssueIdOrKeyQuery {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Atlassian.Jira.RemoteIssueLink.coder).parse(json: json)) }
                if json.isObject { return .remoteIssueLink(try Atlassian.Jira.RemoteIssueLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Atlassian.Jira.RemoteIssueLink.coder).json(value)
                case .remoteIssueLink(let value): try Atlassian.Jira.RemoteIssueLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
