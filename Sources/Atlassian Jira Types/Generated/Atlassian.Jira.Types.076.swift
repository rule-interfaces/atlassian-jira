public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transitions: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var transitions: [Atlassian.Jira.IssueTransition]?

        public init(expand: String? = nil, transitions: [Atlassian.Jira.IssueTransition]? = nil) {
            self.expand = expand
            self.transitions = transitions
        }
    }
}
