public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TypeValue: TypeValue.Interface, Sendable {
        public protocol Interface {
            var accessible: AtlassianJiraContracts3.Project.TypeValue.Accessible { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectType]
            func get(projectTypeKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectType
        }
    }
}

extension AtlassianJiraContracts3.Project.TypeValue: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.TypeValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project/type"
    }
}

extension AtlassianJiraContracts3.Project.TypeValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/accessible")
        "rest/api/3/project/type"
        \.projectTypeKey
    }
}
