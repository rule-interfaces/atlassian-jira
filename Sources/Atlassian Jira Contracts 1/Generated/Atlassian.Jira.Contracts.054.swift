public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var timetracking: AtlassianJiraContracts1.Configuration.Timetracking { get }
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Configuration
        }
    }
}

extension AtlassianJiraContracts1.Configuration: HTTP.Interface {}

extension AtlassianJiraContracts1.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/configuration"
    }
}
