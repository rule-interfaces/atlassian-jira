public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditPage: Hashable, Sendable, JSON.Coded {
        public var entries: [Atlassian.Jira.AuditEntry]?
        @Named("isLast")
        public var isLast: Bool?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("nextPageURL")
        public var nextPageUrl: String?

        public init(entries: [Atlassian.Jira.AuditEntry]? = nil, isLast: Bool? = nil, nextPageToken: String? = nil, nextPageUrl: String? = nil) {
            self.entries = entries
            self.isLast = isLast
            self.nextPageToken = nextPageToken
            self.nextPageUrl = nextPageUrl
        }
    }
}
