import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryToSanitize: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("accountId")
        public var accountId: String?

        public init(query: String, accountId: String? = nil) {
            self.query = query
            self.accountId = accountId
        }
    }
}
