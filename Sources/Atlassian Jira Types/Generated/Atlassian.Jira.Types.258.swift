public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeEvent: Hashable, Sendable, JSON.Coded {
        public var event: Atlassian.Jira.NotificationEvent?
        public var notifications: [Atlassian.Jira.EventNotification]?

        public init(event: Atlassian.Jira.NotificationEvent? = nil, notifications: [Atlassian.Jira.EventNotification]? = nil) {
            self.event = event
            self.notifications = notifications
        }
    }
}
