import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeMultiUserField: Hashable, Sendable, JSON.Coded {
        @Named("accountIds")
        public var accountIds: [String]
        @Named("contextId")
        public var contextId: String
        public var type: String

        public init(accountIds: [String], contextId: String, type: String) {
            self.accountIds = accountIds
            self.contextId = contextId
            self.type = type
        }
    }
}
