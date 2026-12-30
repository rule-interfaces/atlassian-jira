public import Atlassian_Jira_Types
import Coder_Macros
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
    public struct Components: Components.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Components.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectComponent]
        }
    }
}

extension AtlassianJiraContracts3.Project.Components: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Components.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "components"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Components.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Components {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Components.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("componentSource")
        public var componentSource: AtlassianJiraContracts3.Project.Components.Request.ListQuery.ComponentSource?

        public init(componentSource: AtlassianJiraContracts3.Project.Components.Request.ListQuery.ComponentSource? = nil) {
            self.componentSource = componentSource
        }
    }
}

extension AtlassianJiraContracts3.Project.Components.Request.ListQuery.ComponentSource {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts3.Project.Components.Request.ListQuery {
    public enum ComponentSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case jira
        case compass
        case auto
    }
}
