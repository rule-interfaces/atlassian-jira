public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gadgets: Gadgets.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AvailableDashboardGadgetsResponse
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadgets: HTTP.Interface {}

extension AtlassianJiraContracts1.Dashboard.Gadgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/dashboard/gadgets"
    }
}
