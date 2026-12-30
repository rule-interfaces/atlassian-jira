public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoundUsers: Hashable, Sendable, JSON.Coded {
        public var header: String?
        public var total: Int32?
        public var users: [Atlassian.Jira.UserPickerUser]?

        public init(header: String? = nil, total: Int32? = nil, users: [Atlassian.Jira.UserPickerUser]? = nil) {
            self.header = header
            self.total = total
            self.users = users
        }
    }
}
