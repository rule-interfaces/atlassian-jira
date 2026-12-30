public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notificationscheme: Notificationscheme.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Notificationscheme.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationScheme
        }
    }
}

extension AtlassianJiraContracts3.Project.Notificationscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Notificationscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "notificationscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Notificationscheme.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Notificationscheme {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Notificationscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
