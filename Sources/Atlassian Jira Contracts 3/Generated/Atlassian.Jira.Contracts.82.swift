public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts3.Screens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddToDefault: AddToDefault.Interface, Sendable {
        public protocol Interface {
            func add(fieldId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Screens.AddToDefault: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.AddToDefault.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screens/addToDefault"
        \.fieldId
    }
}
