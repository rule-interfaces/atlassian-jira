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
public import JSON_Macros

extension AtlassianJiraContracts1.Fieldconfigurationscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationSchemeProjectsPage
            func set(_ request: AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project: HTTP.Interface {}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/fieldconfigurationscheme/project"
        HTTP.Query.form(AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/fieldconfigurationscheme/project"
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project {
    public enum Request {}
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: [Int64]
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.projectId = projectId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("fieldConfigurationSchemeId")
        public var fieldConfigurationSchemeId: String?

        public init(projectId: String, fieldConfigurationSchemeId: String? = nil) {
            self.projectId = projectId
            self.fieldConfigurationSchemeId = fieldConfigurationSchemeId
        }
    }
}
