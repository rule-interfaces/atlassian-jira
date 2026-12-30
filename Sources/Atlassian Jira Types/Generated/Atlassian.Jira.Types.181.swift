public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeUsageDTO: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String?
        @Named("workflowSchemes")
        public var workflowSchemes: Atlassian.Jira.WorkflowSchemeUsagePage?

        public init(workflowId: String? = nil, workflowSchemes: Atlassian.Jira.WorkflowSchemeUsagePage? = nil) {
            self.workflowId = workflowId
            self.workflowSchemes = workflowSchemes
        }
    }
}
