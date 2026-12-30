public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3.Screens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableFields: AvailableFields.Interface, Sendable {
        public protocol Interface {
            func list(screenId: Int64) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableField]
        }
    }
}

extension AtlassianJiraContracts3.Screens.AvailableFields: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.AvailableFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screens"
        \.screenId
        "availableFields"
    }
}
