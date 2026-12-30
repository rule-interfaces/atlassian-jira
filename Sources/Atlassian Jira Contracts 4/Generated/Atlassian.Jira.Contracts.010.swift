public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuscategory: Statuscategory.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatusCategory]
            func get(idOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusCategory
        }
    }
}

extension AtlassianJiraContracts4.Statuscategory: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuscategory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuscategory"
    }
}

extension AtlassianJiraContracts4.Statuscategory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuscategory"
        \.idOrKey
    }
}
