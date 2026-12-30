public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applicationrole: Applicationrole.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationRole]
            func get(key: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ApplicationRole
        }
    }
}

extension AtlassianJiraContracts1.Applicationrole: HTTP.Interface {}

extension AtlassianJiraContracts1.Applicationrole.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/applicationrole"
    }
}

extension AtlassianJiraContracts1.Applicationrole.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/applicationrole"
        \.key
    }
}
