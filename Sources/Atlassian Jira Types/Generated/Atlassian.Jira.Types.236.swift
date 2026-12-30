public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenWithTab: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var name: String?
        public var scope: Atlassian.Jira.Scope?
        public var tab: Atlassian.Jira.ScreenableTab?

        public init(description: String? = nil, id: Int64? = nil, name: String? = nil, scope: Atlassian.Jira.Scope? = nil, tab: Atlassian.Jira.ScreenableTab? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.scope = scope
            self.tab = tab
        }
    }
}
