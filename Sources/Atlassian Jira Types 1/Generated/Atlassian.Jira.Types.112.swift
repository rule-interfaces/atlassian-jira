import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMigration: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var key: String?
        public var username: String?

        public init(accountId: String? = nil, key: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.key = key
            self.username = username
        }
    }
}
