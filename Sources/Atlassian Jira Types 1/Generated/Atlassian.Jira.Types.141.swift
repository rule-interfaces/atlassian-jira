import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorklogCompositeKey: Hashable, Sendable, JSON.Coded {
        @Named("issueId")
        public var issueId: Int64?
        @Named("worklogId")
        public var worklogId: Int64?

        public init(issueId: Int64? = nil, worklogId: Int64? = nil) {
            self.issueId = issueId
            self.worklogId = worklogId
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkWorklogKeyResponse: Hashable, Sendable, JSON.Coded {
        public var worklogs: [Atlassian.Jira.WorklogKeyResult]?

        public init(worklogs: [Atlassian.Jira.WorklogKeyResult]? = nil) {
            self.worklogs = worklogs
        }
    }
}
