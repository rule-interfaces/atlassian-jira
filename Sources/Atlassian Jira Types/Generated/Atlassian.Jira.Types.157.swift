public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAndReconcileResults: Hashable, Sendable, JSON.Coded {
        @Named("isLast")
        public var isLast: Bool?
        public var issues: [Atlassian.Jira.Issue]?
        public var names: [String: String]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var schema: [String: Atlassian.Jira.JsonType]?
        public var warnings: [Atlassian.Jira.SearchWarning]?

        public init(
            isLast: Bool? = nil,
            issues: [Atlassian.Jira.Issue]? = nil,
            names: [String: String]? = nil,
            nextPageToken: String? = nil,
            schema: [String: Atlassian.Jira.JsonType]? = nil,
            warnings: [Atlassian.Jira.SearchWarning]? = nil
        ) {
            self.isLast = isLast
            self.issues = issues
            self.names = names
            self.nextPageToken = nextPageToken
            self.schema = schema
            self.warnings = warnings
        }
    }
}
