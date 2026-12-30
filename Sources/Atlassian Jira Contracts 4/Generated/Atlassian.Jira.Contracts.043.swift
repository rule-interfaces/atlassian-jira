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
public import JSON

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var query: AtlassianJiraContracts4.User.Search.Query { get }
            func callAsFunction(_ query: AtlassianJiraContracts4.User.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User]
        }
    }
}

extension AtlassianJiraContracts4.User.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/search"
        HTTP.Query.form(AtlassianJiraContracts4.User.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.User.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var username: String?
        @Named("accountId")
        public var accountId: String?
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        public var property: String?

        public init(query: String? = nil, username: String? = nil, accountId: String? = nil, startAt: Int32? = nil, maxResults: Int32? = nil, property: String? = nil) {
            self.query = query
            self.username = username
            self.accountId = accountId
            self.startAt = startAt
            self.maxResults = maxResults
            self.property = property
        }
    }
}
