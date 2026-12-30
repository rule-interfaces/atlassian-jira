public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatusDetails]
            func get(idOrName: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusDetails
        }
    }
}

extension AtlassianJiraContracts4.Status: HTTP.Interface {}

extension AtlassianJiraContracts4.Status.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/status"
    }
}

extension AtlassianJiraContracts4.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/status"
        \.idOrName
    }
}
