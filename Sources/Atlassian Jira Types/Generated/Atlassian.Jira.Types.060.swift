public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkIssueResults: Hashable, Sendable, JSON.Coded {
        @Named("issueErrors")
        public var issueErrors: [Atlassian.Jira.IssueError]?
        public var issues: [Atlassian.Jira.Issue]?

        public init(issueErrors: [Atlassian.Jira.IssueError]? = nil, issues: [Atlassian.Jira.Issue]? = nil) {
            self.issueErrors = issueErrors
            self.issues = issues
        }
    }
}
