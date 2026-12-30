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
    public struct DataPolicy: DataPolicy.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts1.DataPolicy.Project { get }
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkspaceDataPolicy
        }
    }
}

extension AtlassianJiraContracts1.DataPolicy: HTTP.Interface {}

extension AtlassianJiraContracts1.DataPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/data-policy"
    }
}
