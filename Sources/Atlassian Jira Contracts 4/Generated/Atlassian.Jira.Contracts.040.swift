public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Properties.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys
            func get(propertyKey: String, _ query: AtlassianJiraContracts4.User.Properties.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty
            func set(
                propertyKey: String,
                _ query: AtlassianJiraContracts4.User.Properties.Request.SetQuery,
                _ request: JSON
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(propertyKey: String, _ query: AtlassianJiraContracts4.User.Properties.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.User.Properties: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/properties"
        HTTP.Query.form(AtlassianJiraContracts4.User.Properties.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/properties"
        \.propertyKey
        HTTP.Query.form(AtlassianJiraContracts4.User.Properties.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Properties.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/user/properties"
        \.propertyKey
        HTTP.Query.form(AtlassianJiraContracts4.User.Properties.Request.SetQuery.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.User.Properties.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/user/properties"
        \.propertyKey
        HTTP.Query.form(AtlassianJiraContracts4.User.Properties.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Properties {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("userKey")
        public var userKey: String?
        public var username: String?

        public init(accountId: String? = nil, userKey: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.userKey = userKey
            self.username = username
        }
    }
}

extension AtlassianJiraContracts4.User.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("userKey")
        public var userKey: String?
        public var username: String?

        public init(accountId: String? = nil, userKey: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.userKey = userKey
            self.username = username
        }
    }
}

extension AtlassianJiraContracts4.User.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("userKey")
        public var userKey: String?
        public var username: String?

        public init(accountId: String? = nil, userKey: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.userKey = userKey
            self.username = username
        }
    }
}

extension AtlassianJiraContracts4.User.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("userKey")
        public var userKey: String?
        public var username: String?

        public init(accountId: String? = nil, userKey: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.userKey = userKey
            self.username = username
        }
    }
}
