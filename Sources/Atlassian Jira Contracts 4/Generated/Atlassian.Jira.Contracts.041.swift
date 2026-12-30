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

extension AtlassianJiraContracts4.User.Search.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Search.Query.Key.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserKeyPage
        }
    }
}

extension AtlassianJiraContracts4.User.Search.Query.Key: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Search.Query.Key.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/search/query/key"
        HTTP.Query.form(AtlassianJiraContracts4.User.Search.Query.Key.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Search.Query.Key {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Search.Query.Key.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResult")
        public var maxResult: Int32?

        public init(query: String, startAt: Int64? = nil, maxResult: Int32? = nil) {
            self.query = query
            self.startAt = startAt
            self.maxResult = maxResult
        }
    }
}
