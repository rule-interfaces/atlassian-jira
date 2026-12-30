public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var icon: Atlassian.Jira.Icon?
        public var resolved: Bool?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(icon: Atlassian.Jira.Icon? = nil, resolved: Bool? = nil, additional: [String: JSON] = [:]) {
            self.icon = icon
            self.resolved = resolved
            self.additional = additional
        }
    }
}
