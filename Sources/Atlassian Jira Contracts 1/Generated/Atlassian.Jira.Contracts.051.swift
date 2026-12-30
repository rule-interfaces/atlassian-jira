public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts1.Configuration.Timetracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.TimeTrackingProvider]
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.List: HTTP.Interface {}

extension AtlassianJiraContracts1.Configuration.Timetracking.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/configuration/timetracking/list"
    }
}
