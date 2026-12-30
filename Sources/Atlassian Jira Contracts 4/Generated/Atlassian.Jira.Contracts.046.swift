public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var assignable: AtlassianJiraContracts4.User.Assignable { get }
            var bulk: AtlassianJiraContracts4.User.Bulk { get }
            var columns: AtlassianJiraContracts4.User.Columns { get }
            var email: AtlassianJiraContracts4.User.Email { get }
            var groups: AtlassianJiraContracts4.User.Groups { get }
            var permission: AtlassianJiraContracts4.User.Permission { get }
            var picker: AtlassianJiraContracts4.User.Picker { get }
            var properties: AtlassianJiraContracts4.User.Properties { get }
            var search: AtlassianJiraContracts4.User.Search { get }
            var viewissue: AtlassianJiraContracts4.User.Viewissue { get }
            func get(_ query: AtlassianJiraContracts4.User.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.User
            func create(_ request: AtlassianJiraContracts4.User.Request.Create) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.User>
            func delete(_ query: AtlassianJiraContracts4.User.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.User: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user"
        HTTP.Query.form(AtlassianJiraContracts4.User.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/user"
        HTTP.Body.json(AtlassianJiraContracts4.User.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Atlassian.Jira.User.Codec>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Atlassian.Jira.User.coder)), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.User.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/user"
        HTTP.Query.form(AtlassianJiraContracts4.User.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.User {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        public var username: String?
        public var key: String?
        public var expand: String?

        public init(accountId: String? = nil, username: String? = nil, key: String? = nil, expand: String? = nil) {
            self.accountId = accountId
            self.username = username
            self.key = key
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String
        public var products: [String]
        @Named("applicationKeys")
        public var applicationKeys: [String]?
        @Named("displayName")
        public var displayName: String?
        public var key: String?
        public var name: String?
        public var password: String?
        public var `self`: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            emailAddress: String,
            products: [String],
            applicationKeys: [String]? = nil,
            displayName: String? = nil,
            key: String? = nil,
            name: String? = nil,
            password: String? = nil,
            self _self: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.emailAddress = emailAddress
            self.products = products
            self.applicationKeys = applicationKeys
            self.displayName = displayName
            self.key = key
            self.name = name
            self.password = password
            self.`self` = _self
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts4.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String
        public var username: String?
        public var key: String?

        public init(accountId: String, username: String? = nil, key: String? = nil) {
            self.accountId = accountId
            self.username = username
            self.key = key
        }
    }
}
