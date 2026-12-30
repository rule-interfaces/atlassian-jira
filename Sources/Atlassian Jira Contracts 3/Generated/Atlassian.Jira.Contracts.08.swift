public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Myself: Myself.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts3.Myself.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.User
        }
    }
}

extension AtlassianJiraContracts3.Myself: HTTP.Interface {}

extension AtlassianJiraContracts3.Myself.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/myself"
        HTTP.Query.form(AtlassianJiraContracts3.Myself.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Myself {
    public enum Request {}
}

extension AtlassianJiraContracts3.Myself.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
