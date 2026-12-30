public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSubscription: Hashable, Sendable, JSON.Coded {
        public var group: Atlassian.Jira.GroupName?
        public var id: Int64?
        public var user: Atlassian.Jira.User?

        public init(group: Atlassian.Jira.GroupName? = nil, id: Int64? = nil, user: Atlassian.Jira.User? = nil) {
            self.group = group
            self.id = id
            self.user = user
        }
    }
}
