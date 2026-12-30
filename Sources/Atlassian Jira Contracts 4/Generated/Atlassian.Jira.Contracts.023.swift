public import Atlassian_Jira_Types
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            func get(
                type: String,
                id: Int64,
                _ query: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders, [Byte]>
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar: HTTP.Interface {}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/universal_avatar/view/type"
        \.type
        "avatar"
        \.id
        HTTP.Query.form(AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Atlassian.Jira.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar {
    public enum Request {}
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Size?
        public var format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Format?

        public init(
            size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Size? = nil,
            format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Format? = nil
        ) {
            self.size = size
            self.format = format
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar {
    public enum Reply {}
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentType: String?

        public init(contentType: String? = nil) {
            self.contentType = contentType
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Size {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery {
    public enum Size: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case xsmall
        case small
        case medium
        case large
        case xlarge
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case png
        case svg
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders {
    public static var names: [String] { ["Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentType: values.contentType)
    }

    public var values: Values { .init(contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Type")
        public var contentType: String?

        public init(contentType: String? = nil) {
            self.contentType = contentType
        }
    }
}
