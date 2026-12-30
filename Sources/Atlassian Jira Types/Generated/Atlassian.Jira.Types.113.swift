public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeEventDetails: Hashable, Sendable, JSON.Coded {
        public var event: Atlassian.Jira.NotificationSchemeEventTypeId
        public var notifications: [Atlassian.Jira.NotificationSchemeNotificationDetails]
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(event: Atlassian.Jira.NotificationSchemeEventTypeId, notifications: [Atlassian.Jira.NotificationSchemeNotificationDetails], additional: [String: JSON] = [:]) {
            self.event = event
            self.notifications = notifications
            self.additional = additional
        }
    }
}
