public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Notificationscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notification: Notification.Interface, Sendable {
        public protocol Interface {
            func delete(notificationSchemeId: String, notificationId: String) async throws(Atlassian.Jira.Failure)
            func update(notificationSchemeId: String, _ request: AtlassianJiraContracts3.Notificationscheme.Notification.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Notification: HTTP.Interface {}

extension AtlassianJiraContracts3.Notificationscheme.Notification.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/notificationscheme"
        \.notificationSchemeId
        "notification"
        \.notificationId
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Notification.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/notificationscheme"
        \.notificationSchemeId
        "notification"
        HTTP.Body.json(AtlassianJiraContracts3.Notificationscheme.Notification.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Notification {
    public enum Request {}
}

extension AtlassianJiraContracts3.Notificationscheme.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("notificationSchemeEvents")
        public var notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails]
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails], additional: [String: JSON] = [:]) {
            self.notificationSchemeEvents = notificationSchemeEvents
            self.additional = additional
        }
    }
}
