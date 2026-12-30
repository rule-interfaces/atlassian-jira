public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkTransitionGetAvailableTransitions: Hashable, Sendable, JSON.Coded {
        @Named("availableTransitions")
        public var availableTransitions: [Atlassian.Jira.IssueBulkTransitionForWorkflow]?
        @Named("endingBefore")
        public var endingBefore: String?
        @Named("startingAfter")
        public var startingAfter: String?

        public init(availableTransitions: [Atlassian.Jira.IssueBulkTransitionForWorkflow]? = nil, endingBefore: String? = nil, startingAfter: String? = nil) {
            self.availableTransitions = availableTransitions
            self.endingBefore = endingBefore
            self.startingAfter = startingAfter
        }
    }
}
