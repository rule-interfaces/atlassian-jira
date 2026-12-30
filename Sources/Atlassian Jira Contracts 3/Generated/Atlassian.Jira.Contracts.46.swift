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
import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Component: Component.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Component.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ComponentWithIssueCountPage
        }
    }
}

extension AtlassianJiraContracts3.Project.Component: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Component.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "component"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Component.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Component {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Component.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?
        @Named("componentSource")
        public var componentSource: AtlassianJiraContracts3.Project.Component.Request.ListQuery.ComponentSource?
        public var query: String?

        public init(
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            orderBy: String? = nil,
            componentSource: AtlassianJiraContracts3.Project.Component.Request.ListQuery.ComponentSource? = nil,
            query: String? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.componentSource = componentSource
            self.query = query
        }
    }
}

extension AtlassianJiraContracts3.Project.Component.Request.ListQuery.ComponentSource {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts3.Project.Component.Request.ListQuery {
    public enum ComponentSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case jira
        case compass
        case auto
    }
}
