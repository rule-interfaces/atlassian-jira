public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeEventTypeId: Hashable, Sendable, JSON.Coded {
        public var id: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: String, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}
