import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeAssociation: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]
        @Named("workflowId")
        public var workflowId: String

        public init(issueTypeIds: [String], workflowId: String) {
            self.issueTypeIds = issueTypeIds
            self.workflowId = workflowId
        }
    }
}
