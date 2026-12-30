import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeNotificationDetails: Hashable, Sendable, JSON.Coded {
        @Named("notificationType")
        public var notificationType: String
        public var parameter: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(notificationType: String, parameter: String? = nil, additional: [String: JSON] = [:]) {
            self.notificationType = notificationType
            self.parameter = parameter
            self.additional = additional
        }
    }
}
