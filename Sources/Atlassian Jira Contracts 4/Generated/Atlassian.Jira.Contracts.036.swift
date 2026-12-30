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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.User.Groups.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.GroupName]
        }
    }
}

extension AtlassianJiraContracts4.User.Groups: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/groups"
        HTTP.Query.form(AtlassianJiraContracts4.User.Groups.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Groups {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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
