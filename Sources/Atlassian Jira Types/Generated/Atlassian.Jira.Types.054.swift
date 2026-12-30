public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoundGroups: Hashable, Sendable, JSON.Coded {
        public var groups: [Atlassian.Jira.FoundGroup]?
        public var header: String?
        public var total: Int32?

        public init(groups: [Atlassian.Jira.FoundGroup]? = nil, header: String? = nil, total: Int32? = nil) {
            self.groups = groups
            self.header = header
            self.total = total
        }
    }
}
