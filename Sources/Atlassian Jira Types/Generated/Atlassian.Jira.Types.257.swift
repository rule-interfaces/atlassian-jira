public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SanitizedJqlQuery: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var errors: Atlassian.Jira.ErrorCollection?
        @Named("initialQuery")
        public var initialQuery: String?
        @Named("sanitizedQuery")
        public var sanitizedQuery: String?

        public init(accountId: String? = nil, errors: Atlassian.Jira.ErrorCollection? = nil, initialQuery: String? = nil, sanitizedQuery: String? = nil) {
            self.accountId = accountId
            self.errors = errors
            self.initialQuery = initialQuery
            self.sanitizedQuery = sanitizedQuery
        }
    }
}
