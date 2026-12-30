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

extension AtlassianJiraContracts3.Notificationscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts3.Notificationscheme.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemeAndProjectMappingPage
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Project: HTTP.Interface {}

extension AtlassianJiraContracts3.Notificationscheme.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/notificationscheme/project"
        HTTP.Query.form(AtlassianJiraContracts3.Notificationscheme.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Project {
    public enum Request {}
}

extension AtlassianJiraContracts3.Notificationscheme.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        @Named("notificationSchemeId")
        public var notificationSchemeId: [String]?
        @Named("projectId")
        public var projectId: [String]?

        public init(startAt: String? = nil, maxResults: String? = nil, notificationSchemeId: [String]? = nil, projectId: [String]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.notificationSchemeId = notificationSchemeId
            self.projectId = projectId
        }
    }
}
