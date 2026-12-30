import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkIssueIsWatching: Hashable, Sendable, JSON.Coded {
        @Named("issuesIsWatching")
        public var issuesIsWatching: [String: Bool]?

        public init(issuesIsWatching: [String: Bool]? = nil) {
            self.issuesIsWatching = issuesIsWatching
        }
    }
}
