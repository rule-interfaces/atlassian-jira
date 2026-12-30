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

extension AtlassianJiraContracts4.Statuses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByNames: ByNames.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.Statuses.ByNames.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus]
        }
    }
}

extension AtlassianJiraContracts4.Statuses.ByNames: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuses.ByNames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuses/byNames"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.ByNames.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Statuses.ByNames {
    public enum Request {}
}

extension AtlassianJiraContracts4.Statuses.ByNames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]
        @Named("projectId")
        public var projectId: String?

        public init(name: [String], projectId: String? = nil) {
            self.name = name
            self.projectId = projectId
        }
    }
}
