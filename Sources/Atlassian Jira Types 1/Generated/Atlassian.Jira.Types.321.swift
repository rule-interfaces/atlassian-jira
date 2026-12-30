import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserContextVariable: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var type: String

        public init(accountId: String, type: String) {
            self.accountId = accountId
            self.type = type
        }
    }
}
