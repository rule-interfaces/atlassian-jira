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
import JSON

extension AtlassianJiraContracts4.User.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts4.User.Email.Bulk.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UnrestrictedUserEmail
        }
    }
}

extension AtlassianJiraContracts4.User.Email.Bulk: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Email.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/email/bulk"
        HTTP.Query.form(AtlassianJiraContracts4.User.Email.Bulk.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Email.Bulk {
    public enum Request {}
}

extension AtlassianJiraContracts4.User.Email.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: [String]

        public init(accountId: [String]) {
            self.accountId = accountId
        }
    }
}
