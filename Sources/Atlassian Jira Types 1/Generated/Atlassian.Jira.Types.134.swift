import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeWorkflowMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueType")
        public var issueType: String?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?
        public var workflow: String?

        public init(issueType: String? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) {
            self.issueType = issueType
            self.updateDraftIfNeeded = updateDraftIfNeeded
            self.workflow = workflow
        }
    }
}
