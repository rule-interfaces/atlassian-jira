public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts3.Screens.Tabs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func apply(screenId: Int64, tabId: Int64, pos: Int32) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Move: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.Tabs.Move.Apply: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        "move"
        \.pos
    }
}
