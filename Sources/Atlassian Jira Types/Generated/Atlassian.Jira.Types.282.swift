public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowHistoryItem: Hashable, Sendable, JSON.Coded {
        @Named("changeSummary")
        public var changeSummary: Atlassian.Jira.WorkflowChangeSummary?
        @Named("isIntermediate")
        public var isIntermediate: Bool?
        @Named("workflowId")
        public var workflowId: String?
        @Named("workflowVersion")
        public var workflowVersion: Int64?
        @Named("writtenAt")
        public var writtenAt: String?

        public init(changeSummary: Atlassian.Jira.WorkflowChangeSummary? = nil, isIntermediate: Bool? = nil, workflowId: String? = nil, workflowVersion: Int64? = nil, writtenAt: String? = nil) {
            self.changeSummary = changeSummary
            self.isIntermediate = isIntermediate
            self.workflowId = workflowId
            self.workflowVersion = workflowVersion
            self.writtenAt = writtenAt
        }
    }
}
