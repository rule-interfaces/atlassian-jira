public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts3.ProjectTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RemoveTemplate: RemoveTemplate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/project-template/remove-template"
        HTTP.Query.form(AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("templateKey")
        public var templateKey: String

        public init(templateKey: String) {
            self.templateKey = templateKey
        }
    }
}
