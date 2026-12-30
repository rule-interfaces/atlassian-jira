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

extension AtlassianJiraContracts3.ProjectTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveTemplate: LiveTemplate.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectTemplateModel
        }
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.LiveTemplate: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project-template/live-template"
        HTTP.Query.form(AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.LiveTemplate {
    public enum Request {}
}

extension AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("templateKey")
        public var templateKey: String?

        public init(projectId: String? = nil, templateKey: String? = nil) {
            self.projectId = projectId
            self.templateKey = templateKey
        }
    }
}
