import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeUserField: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("contextId")
        public var contextId: String
        public var type: String
        @Named("userFilter")
        public var userFilter: Atlassian.Jira.UserFilter?

        public init(accountId: String, contextId: String, type: String, userFilter: Atlassian.Jira.UserFilter? = nil) {
            self.accountId = accountId
            self.contextId = contextId
            self.type = type
            self.userFilter = userFilter
        }
    }
}
