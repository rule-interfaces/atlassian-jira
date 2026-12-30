import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationEvent: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var name: String?
        @Named("templateEvent")
        public var templateEvent: Atlassian.Jira.Indirect<Atlassian.Jira.NotificationEvent>?

        public init(description: String? = nil, id: Int64? = nil, name: String? = nil, templateEvent: Atlassian.Jira.Indirect<Atlassian.Jira.NotificationEvent>? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.templateEvent = templateEvent
        }
    }
}
