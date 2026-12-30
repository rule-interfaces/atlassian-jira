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

extension AtlassianJiraContracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.Users.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User]
        }
    }
}

extension AtlassianJiraContracts4.Users.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Users.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/users/search"
        HTTP.Query.form(AtlassianJiraContracts4.Users.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Users.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Users.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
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
