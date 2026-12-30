public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueArchivalSyncResponse: Hashable, Sendable, JSON.Coded {
        public var errors: Atlassian.Jira.Errors?
        @Named("numberOfIssuesUpdated")
        public var numberOfIssuesUpdated: Int64?

        public init(errors: Atlassian.Jira.Errors? = nil, numberOfIssuesUpdated: Int64? = nil) {
            self.errors = errors
            self.numberOfIssuesUpdated = numberOfIssuesUpdated
        }
    }
}
