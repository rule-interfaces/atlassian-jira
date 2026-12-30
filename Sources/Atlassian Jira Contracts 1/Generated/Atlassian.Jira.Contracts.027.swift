public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Avatar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct System: System.Interface, Sendable {
        public protocol Interface {
            func get(type: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SystemAvatars
        }
    }
}

extension AtlassianJiraContracts1.Avatar.System: HTTP.Interface {}

extension AtlassianJiraContracts1.Avatar.System.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/avatar"
        \.type
        "system"
    }
}
