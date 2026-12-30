import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkTransitionSubmitInput: Hashable, Sendable, JSON.Coded {
        @Named("selectedIssueIdsOrKeys")
        public var selectedIssueIdsOrKeys: [String]
        @Named("transitionId")
        public var transitionId: String

        public init(selectedIssueIdsOrKeys: [String], transitionId: String) {
            self.selectedIssueIdsOrKeys = selectedIssueIdsOrKeys
            self.transitionId = transitionId
        }
    }
}
