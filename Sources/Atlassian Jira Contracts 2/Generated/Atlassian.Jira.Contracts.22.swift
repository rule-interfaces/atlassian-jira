public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts2.Instance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct License: License.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.License
        }
    }
}

extension AtlassianJiraContracts2.Instance.License: HTTP.Interface {}

extension AtlassianJiraContracts2.Instance.License.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/instance/license"
    }
}
