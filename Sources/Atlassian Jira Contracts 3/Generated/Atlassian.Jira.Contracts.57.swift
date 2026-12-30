public import Atlassian_Jira_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuesecuritylevelscheme: Issuesecuritylevelscheme.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityScheme
        }
    }
}

extension AtlassianJiraContracts3.Project.Issuesecuritylevelscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Issuesecuritylevelscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "issuesecuritylevelscheme"
    }
}
