import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueMatchesForJQL: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        @Named("matchedIssues")
        public var matchedIssues: [Int64]

        public init(errors: [String], matchedIssues: [Int64]) {
            self.errors = errors
            self.matchedIssues = matchedIssues
        }
    }
}
