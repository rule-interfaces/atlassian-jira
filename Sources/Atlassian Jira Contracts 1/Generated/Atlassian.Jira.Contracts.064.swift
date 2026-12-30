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

extension AtlassianJiraContracts1.DataPolicy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.DataPolicy.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectDataPolicies
        }
    }
}

extension AtlassianJiraContracts1.DataPolicy.Project: HTTP.Interface {}

extension AtlassianJiraContracts1.DataPolicy.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/data-policy/project"
        HTTP.Query.form(AtlassianJiraContracts1.DataPolicy.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.DataPolicy.Project {
    public enum Request {}
}

extension AtlassianJiraContracts1.DataPolicy.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ids: String?

        public init(ids: String? = nil) {
            self.ids = ids
        }
    }
}
