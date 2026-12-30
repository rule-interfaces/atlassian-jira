import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRoleUser: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?

        public init(accountId: String? = nil) {
            self.accountId = accountId
        }
    }
}
