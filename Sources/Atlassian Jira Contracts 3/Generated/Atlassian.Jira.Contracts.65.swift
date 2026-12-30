public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.ProjectTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SaveTemplate: SaveTemplate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SaveTemplateResponse
        }
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.SaveTemplate: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project-template/save-template"
        HTTP.Body.json(AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.SaveTemplate {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("templateDescription")
        public var templateDescription: String?
        @Named("templateFromProjectRequest")
        public var templateFromProjectRequest: Atlassian.Jira.SaveProjectTemplateRequest?
        @Named("templateName")
        public var templateName: String?

        public init(templateDescription: String? = nil, templateFromProjectRequest: Atlassian.Jira.SaveProjectTemplateRequest? = nil, templateName: String? = nil) {
            self.templateDescription = templateDescription
            self.templateFromProjectRequest = templateFromProjectRequest
            self.templateName = templateName
        }
    }
}
