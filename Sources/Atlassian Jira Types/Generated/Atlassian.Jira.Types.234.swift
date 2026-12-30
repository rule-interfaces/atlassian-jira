public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveOptionFromIssuesResult: Hashable, Sendable, JSON.Coded {
        public var errors: Atlassian.Jira.SimpleErrorCollection?
        @Named("modifiedIssues")
        public var modifiedIssues: [Int64]?
        @Named("unmodifiedIssues")
        public var unmodifiedIssues: [Int64]?

        public init(errors: Atlassian.Jira.SimpleErrorCollection? = nil, modifiedIssues: [Int64]? = nil, unmodifiedIssues: [Int64]? = nil) {
            self.errors = errors
            self.modifiedIssues = modifiedIssues
            self.unmodifiedIssues = unmodifiedIssues
        }
    }
}
