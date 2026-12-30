public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueBulkTransitionForWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("isTransitionsFiltered")
        public var isTransitionsFiltered: Bool?
        public var issues: [String]?
        public var transitions: [Atlassian.Jira.SimplifiedIssueTransition]?

        public init(isTransitionsFiltered: Bool? = nil, issues: [String]? = nil, transitions: [Atlassian.Jira.SimplifiedIssueTransition]? = nil) {
            self.isTransitionsFiltered = isTransitionsFiltered
            self.issues = issues
            self.transitions = transitions
        }
    }
}
