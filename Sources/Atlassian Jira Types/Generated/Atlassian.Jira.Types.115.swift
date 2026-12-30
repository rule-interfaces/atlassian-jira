public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationScheme: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expand: String?
        public var id: Int64?
        public var name: String?
        @Named("notificationSchemeEvents")
        public var notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEvent]?
        public var projects: [Int64]?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: String?

        public init(
            description: String? = nil,
            expand: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEvent]? = nil,
            projects: [Int64]? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: String? = nil
        ) {
            self.description = description
            self.expand = expand
            self.id = id
            self.name = name
            self.notificationSchemeEvents = notificationSchemeEvents
            self.projects = projects
            self.scope = scope
            self.`self` = _self
        }
    }
}
