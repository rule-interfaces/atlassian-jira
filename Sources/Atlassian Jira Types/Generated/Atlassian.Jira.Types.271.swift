public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemePayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @Named("notificationSchemeEvents")
        public var notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventPayload]?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.NotificationSchemePayload.OnConflict?
        public var pcri: String?

        public init(
            description: String? = nil,
            name: String? = nil,
            notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventPayload]? = nil,
            onConflict: Atlassian.Jira.NotificationSchemePayload.OnConflict? = nil,
            pcri: String? = nil
        ) {
            self.description = description
            self.name = name
            self.notificationSchemeEvents = notificationSchemeEvents
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.NotificationSchemePayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.NotificationSchemePayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
