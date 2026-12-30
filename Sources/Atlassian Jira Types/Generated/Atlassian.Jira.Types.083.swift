public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedIssue: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var key: String?
        public var `self`: String?
        public var transition: Atlassian.Jira.NestedResponse?
        public var watchers: Atlassian.Jira.NestedResponse?

        public init(id: String? = nil, key: String? = nil, self _self: String? = nil, transition: Atlassian.Jira.NestedResponse? = nil, watchers: Atlassian.Jira.NestedResponse? = nil) {
            self.id = id
            self.key = key
            self.`self` = _self
            self.transition = transition
            self.watchers = watchers
        }
    }
}
