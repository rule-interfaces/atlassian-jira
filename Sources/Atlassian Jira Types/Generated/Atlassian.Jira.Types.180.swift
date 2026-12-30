public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowProjectUsage: Hashable, Sendable, JSON.Coded {
        public var projects: Atlassian.Jira.ProjectUsagePage?
        @Named("workflowId")
        public var workflowId: String?

        public init(projects: Atlassian.Jira.ProjectUsagePage? = nil, workflowId: String? = nil) {
            self.projects = projects
            self.workflowId = workflowId
        }
    }
}
