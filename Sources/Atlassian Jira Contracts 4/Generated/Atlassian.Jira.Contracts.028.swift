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

extension AtlassianJiraContracts4.User.Assignable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultiProjectSearch: MultiProjectSearch.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User]
        }
    }
}

extension AtlassianJiraContracts4.User.Assignable.MultiProjectSearch: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/assignable/multiProjectSearch"
        HTTP.Query.form(AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Assignable.MultiProjectSearch {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectKeys")
        public var projectKeys: String
        public var query: String?
        public var username: String?
        @Named("accountId")
        public var accountId: String?
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(projectKeys: String, query: String? = nil, username: String? = nil, accountId: String? = nil, startAt: Int32? = nil, maxResults: Int32? = nil) {
            self.projectKeys = projectKeys
            self.query = query
            self.username = username
            self.accountId = accountId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}
