public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemeAssociations: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String]
        @Named("workflowScheme")
        public var workflowScheme: Atlassian.Jira.WorkflowScheme

        public init(projectIds: [String], workflowScheme: Atlassian.Jira.WorkflowScheme) {
            self.projectIds = projectIds
            self.workflowScheme = workflowScheme
        }
    }
}
