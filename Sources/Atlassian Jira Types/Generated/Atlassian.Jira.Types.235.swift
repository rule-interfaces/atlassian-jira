public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var scope: Atlassian.Jira.Scope?

        public init(id: Int64? = nil, name: String? = nil, scope: Atlassian.Jira.Scope? = nil) {
            self.id = id
            self.name = name
            self.scope = scope
        }
    }
}
