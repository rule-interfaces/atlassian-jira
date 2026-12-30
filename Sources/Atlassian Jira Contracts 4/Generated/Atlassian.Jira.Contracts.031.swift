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

extension AtlassianJiraContracts4.User.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migration: Migration.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Bulk.Migration.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.UserMigration]
        }
    }
}

extension AtlassianJiraContracts4.User.Bulk.Migration: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Bulk.Migration.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/bulk/migration"
        HTTP.Query.form(AtlassianJiraContracts4.User.Bulk.Migration.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Bulk.Migration {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Bulk.Migration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var username: [String]?
        public var key: [String]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, username: [String]? = nil, key: [String]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.username = username
            self.key = key
        }
    }
}
