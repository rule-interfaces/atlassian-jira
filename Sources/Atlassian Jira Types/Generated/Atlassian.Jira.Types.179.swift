public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowProjectIssueTypeUsageDTO: Hashable, Sendable, JSON.Coded {
        @Named("issueTypes")
        public var issueTypes: Atlassian.Jira.WorkflowProjectIssueTypeUsagePage?
        @Named("projectId")
        public var projectId: String?
        @Named("workflowId")
        public var workflowId: String?

        public init(issueTypes: Atlassian.Jira.WorkflowProjectIssueTypeUsagePage? = nil, projectId: String? = nil, workflowId: String? = nil) {
            self.issueTypes = issueTypes
            self.projectId = projectId
            self.workflowId = workflowId
        }
    }
}
