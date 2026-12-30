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
    public struct Securitylevel: Securitylevel.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectIssueSecurityLevels
        }
    }
}

extension AtlassianJiraContracts3.Project.Securitylevel: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Securitylevel.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "securitylevel"
    }
}
