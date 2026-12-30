public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeProjectUsage: Hashable, Sendable, JSON.Coded {
        public var projects: Atlassian.Jira.ProjectUsagePage?
        @Named("workflowSchemeId")
        public var workflowSchemeId: String?

        public init(projects: Atlassian.Jira.ProjectUsagePage? = nil, workflowSchemeId: String? = nil) {
            self.projects = projects
            self.workflowSchemeId = workflowSchemeId
        }
    }
}
