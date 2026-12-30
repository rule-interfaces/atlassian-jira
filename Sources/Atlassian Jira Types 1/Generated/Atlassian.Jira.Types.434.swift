import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeNotificationDetailsPayload: Hashable, Sendable, JSON.Coded {
        @Named("notificationType")
        public var notificationType: String?
        public var parameter: String?

        public init(notificationType: String? = nil, parameter: String? = nil) {
            self.notificationType = notificationType
            self.parameter = parameter
        }
    }
}
