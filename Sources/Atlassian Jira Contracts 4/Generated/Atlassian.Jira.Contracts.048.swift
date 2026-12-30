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

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts4.Users.Search { get }
            func list(_ query: AtlassianJiraContracts4.Users.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User]
        }
    }
}

extension AtlassianJiraContracts4.Users: HTTP.Interface {}

extension AtlassianJiraContracts4.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/users"
        HTTP.Query.form(AtlassianJiraContracts4.Users.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Users {
    public enum Request {}
}

extension AtlassianJiraContracts4.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        public var expand: String?

        public init(startAt: Int32? = nil, maxResults: Int32? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.expand = expand
        }
    }
}
