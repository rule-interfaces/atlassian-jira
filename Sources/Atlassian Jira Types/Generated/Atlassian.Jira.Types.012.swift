public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyKeys: Hashable, Sendable, JSON.Coded {
        public var keys: [Atlassian.Jira.PropertyKey]?

        public init(keys: [Atlassian.Jira.PropertyKey]? = nil) {
            self.keys = keys
        }
    }
}
