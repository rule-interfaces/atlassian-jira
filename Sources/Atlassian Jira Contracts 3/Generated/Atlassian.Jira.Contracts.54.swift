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
public import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Versions.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Version]
        }
    }
}

extension AtlassianJiraContracts3.Project.Versions: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "versions"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Versions.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Versions {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
