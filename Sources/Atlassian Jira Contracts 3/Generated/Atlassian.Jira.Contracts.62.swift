public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.ProjectTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EditTemplate: EditTemplate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts3.ProjectTemplate.EditTemplate.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.EditTemplate: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectTemplate.EditTemplate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project-template/edit-template"
        HTTP.Body.json(AtlassianJiraContracts3.ProjectTemplate.EditTemplate.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.EditTemplate {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.ProjectTemplate.EditTemplate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("templateDescription")
        public var templateDescription: String?
        @Named("templateGenerationOptions")
        public var templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions?
        @Named("templateKey")
        public var templateKey: String?
        @Named("templateName")
        public var templateName: String?

        public init(templateDescription: String? = nil, templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions? = nil, templateKey: String? = nil, templateName: String? = nil) {
            self.templateDescription = templateDescription
            self.templateGenerationOptions = templateGenerationOptions
            self.templateKey = templateKey
            self.templateName = templateName
        }
    }
}
