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
    public struct CustomFieldOption: CustomFieldOption.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldOption
        }
    }
}

extension AtlassianJiraContracts1.CustomFieldOption: HTTP.Interface {}

extension AtlassianJiraContracts1.CustomFieldOption.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/customFieldOption"
        \.id
    }
}
