public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResults: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var issues: [Atlassian.Jira.Issue]?
        @Named("maxResults")
        public var maxResults: Int32?
        public var names: [String: String]?
        public var schema: [String: Atlassian.Jira.JsonType]?
        @Named("startAt")
        public var startAt: Int32?
        public var total: Int32?
        @Named("warningMessages")
        public var warningMessages: [String]?

        public init(
            expand: String? = nil,
            issues: [Atlassian.Jira.Issue]? = nil,
            maxResults: Int32? = nil,
            names: [String: String]? = nil,
            schema: [String: Atlassian.Jira.JsonType]? = nil,
            startAt: Int32? = nil,
            total: Int32? = nil,
            warningMessages: [String]? = nil
        ) {
            self.expand = expand
            self.issues = issues
            self.maxResults = maxResults
            self.names = names
            self.schema = schema
            self.startAt = startAt
            self.total = total
            self.warningMessages = warningMessages
        }
    }
}
