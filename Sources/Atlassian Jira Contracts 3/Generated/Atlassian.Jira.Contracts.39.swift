public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3.Project.TypeValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accessible: Accessible.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectType]
            func get(projectTypeKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectType
        }
    }
}

extension AtlassianJiraContracts3.Project.TypeValue.Accessible: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.TypeValue.Accessible.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project/type/accessible"
    }
}

extension AtlassianJiraContracts3.Project.TypeValue.Accessible.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project/type"
        \.projectTypeKey
        "accessible"
    }
}
