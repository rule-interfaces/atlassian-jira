public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedIssues: Hashable, Sendable, JSON.Coded {
        public var errors: [Atlassian.Jira.BulkOperationErrorResult]?
        public var issues: [Atlassian.Jira.CreatedIssue]?

        public init(errors: [Atlassian.Jira.BulkOperationErrorResult]? = nil, issues: [Atlassian.Jira.CreatedIssue]? = nil) {
            self.errors = errors
            self.issues = issues
        }
    }
}
