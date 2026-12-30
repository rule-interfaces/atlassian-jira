public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimplifiedIssueTransition: Hashable, Sendable, JSON.Coded {
        public var to: Atlassian.Jira.IssueTransitionStatus?
        @Named("transitionId")
        public var transitionId: Int32?
        @Named("transitionName")
        public var transitionName: String?

        public init(to: Atlassian.Jira.IssueTransitionStatus? = nil, transitionId: Int32? = nil, transitionName: String? = nil) {
            self.to = to
            self.transitionId = transitionId
            self.transitionName = transitionName
        }
    }
}
