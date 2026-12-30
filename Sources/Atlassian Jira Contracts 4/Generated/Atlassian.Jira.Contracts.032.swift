public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var migration: AtlassianJiraContracts4.User.Bulk.Migration { get }
            func list(_ query: AtlassianJiraContracts4.User.Bulk.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserPage
        }
    }
}

extension AtlassianJiraContracts4.User.Bulk: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Bulk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/bulk"
        HTTP.Query.form(AtlassianJiraContracts4.User.Bulk.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Bulk {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: [String]
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var username: [String]?
        public var key: [String]?

        public init(accountId: [String], startAt: Int64? = nil, maxResults: Int32? = nil, username: [String]? = nil, key: [String]? = nil) {
            self.accountId = accountId
            self.startAt = startAt
            self.maxResults = maxResults
            self.username = username
            self.key = key
        }
    }
}
