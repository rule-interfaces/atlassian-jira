public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Columns: Columns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Columns.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem]
            func set(_ query: AtlassianJiraContracts4.User.Columns.Request.SetQuery, _ request: AtlassianJiraContracts4.User.Columns.Request.Set) async throws(Atlassian.Jira.Failure)
            func delete(_ query: AtlassianJiraContracts4.User.Columns.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.User.Columns: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Columns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/columns"
        HTTP.Query.form(AtlassianJiraContracts4.User.Columns.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Columns.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/user/columns"
        HTTP.Query.form(AtlassianJiraContracts4.User.Columns.Request.SetQuery.self)
        HTTP.Body.form(AtlassianJiraContracts4.User.Columns.Request.Set.self)
    }
}

extension AtlassianJiraContracts4.User.Columns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/user/columns"
        HTTP.Query.form(AtlassianJiraContracts4.User.Columns.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Columns {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Columns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        public var username: String?

        public init(accountId: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.username = username
        }
    }
}

extension AtlassianJiraContracts4.User.Columns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?

        public init(accountId: String? = nil) {
            self.accountId = accountId
        }
    }
}

extension AtlassianJiraContracts4.User.Columns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Set: Hashable, Sendable, Form.Coded {
        public var columns: [String]?

        public init(columns: [String]? = nil) {
            self.columns = columns
        }
    }
}

extension AtlassianJiraContracts4.User.Columns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        public var username: String?

        public init(accountId: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.username = username
        }
    }
}
