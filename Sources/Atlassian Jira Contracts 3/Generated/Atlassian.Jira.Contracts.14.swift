public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var check: AtlassianJiraContracts3.Permissions.Check { get }
            var project: AtlassianJiraContracts3.Permissions.Project { get }
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Permissions
        }
    }
}

extension AtlassianJiraContracts3.Permissions: HTTP.Interface {}

extension AtlassianJiraContracts3.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/permissions"
    }
}
