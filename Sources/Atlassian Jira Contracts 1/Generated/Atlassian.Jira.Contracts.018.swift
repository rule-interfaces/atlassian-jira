public import Atlassian_Jira_Types
public import Byte
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
import JSON_IETF_RFC_3986

extension AtlassianJiraContracts1.Attachment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: AtlassianJiraContracts1.Attachment.Content.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders, AtlassianJiraContracts1.Attachment.Content.Reply.GetReply>
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Content: HTTP.Interface {}

extension AtlassianJiraContracts1.Attachment.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/attachment/content"
        \.id
        HTTP.Query.form(AtlassianJiraContracts1.Attachment.Content.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders>,
                HTTP.Reply.Cases<AtlassianJiraContracts1.Attachment.Content.Reply.GetReply>
            >,
            Atlassian.Jira.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders.self), AtlassianJiraContracts1.Attachment.Content.Reply.GetReply.coder, redirects: true),
            or: Atlassian.Jira.Failure.refusal
        )
    }
}

extension AtlassianJiraContracts1.Attachment.Content {
    public enum Request {}
}

extension AtlassianJiraContracts1.Attachment.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var redirect: Bool?

        public init(redirect: Bool? = nil) {
            self.redirect = redirect
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Content {
    public enum Reply {}
}

extension AtlassianJiraContracts1.Attachment.Content.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(contentType: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.contentType = contentType
            self.location = location
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Content.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok([Byte])
        case partialContent([Byte])
        case status303
    }
}

extension AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders {
    public static var names: [String] { ["Content-Type", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType, location: values.location)
    }

    public var values: Values { .init(contentType: contentType, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AtlassianJiraContracts1.Attachment.Content.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Type")
        public var contentType: String?
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(contentType: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.contentType = contentType
            self.location = location
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Content.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<AtlassianJiraContracts1.Attachment.Content.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Octets().parse(&reply))
                case 206: .partialContent(try HTTP.Reply.Octets().parse(&reply))
                case 303: .status303
                default: throw .malformed
                }
            },
            writing: { (value: AtlassianJiraContracts1.Attachment.Content.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Octets().serialize(value, into: &reply)
                case (.partialContent(let value), 206): try HTTP.Reply.Octets().serialize(value, into: &reply)
                case (.status303, 303): break
                default: throw .unprintable
                }
            }
        )
    }
}
