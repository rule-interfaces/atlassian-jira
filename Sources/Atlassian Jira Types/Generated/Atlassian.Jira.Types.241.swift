public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditEntry: Hashable, Sendable, JSON.Coded {
        public var caller: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("filterId")
        public var filterId: String?
        public var jql: String?
        @Named("requestUrl")
        public var requestUrl: String?
        public var user: Atlassian.Jira.AuditUser?
        @Named("userAgent")
        public var userAgent: String?
        @Named("validationMessage")
        public var validationMessage: String?

        public init(
            caller: String? = nil,
            createdAt: String? = nil,
            filterId: String? = nil,
            jql: String? = nil,
            requestUrl: String? = nil,
            user: Atlassian.Jira.AuditUser? = nil,
            userAgent: String? = nil,
            validationMessage: String? = nil
        ) {
            self.caller = caller
            self.createdAt = createdAt
            self.filterId = filterId
            self.jql = jql
            self.requestUrl = requestUrl
            self.user = user
            self.userAgent = userAgent
            self.validationMessage = validationMessage
        }
    }
}
