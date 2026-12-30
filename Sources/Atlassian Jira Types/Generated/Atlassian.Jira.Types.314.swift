public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeEventPayload: Hashable, Sendable, JSON.Coded {
        public var event: Atlassian.Jira.NotificationSchemeEventIDPayload?
        public var notifications: [Atlassian.Jira.NotificationSchemeNotificationDetailsPayload]?

        public init(event: Atlassian.Jira.NotificationSchemeEventIDPayload? = nil, notifications: [Atlassian.Jira.NotificationSchemeNotificationDetailsPayload]? = nil) {
            self.event = event
            self.notifications = notifications
        }
    }
}
