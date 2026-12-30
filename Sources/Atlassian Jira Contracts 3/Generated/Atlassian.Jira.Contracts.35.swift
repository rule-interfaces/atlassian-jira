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
import JSON

extension AtlassianJiraContracts3.Priorityscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(schemeId: String, _ query: AtlassianJiraContracts3.Priorityscheme.Projects.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectPage
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Projects: HTTP.Interface {}

extension AtlassianJiraContracts3.Priorityscheme.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priorityscheme"
        \.schemeId
        "projects"
        HTTP.Query.form(AtlassianJiraContracts3.Priorityscheme.Projects.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Projects {
    public enum Request {}
}

extension AtlassianJiraContracts3.Priorityscheme.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        @Named("projectId")
        public var projectId: [Int64]?
        public var query: String?

        public init(startAt: String? = nil, maxResults: String? = nil, projectId: [Int64]? = nil, query: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.projectId = projectId
            self.query = query
        }
    }
}
