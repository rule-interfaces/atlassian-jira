public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCapabilityPayload: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.StatusPayload]?
        @Named("workflowScheme")
        public var workflowScheme: Atlassian.Jira.WorkflowSchemePayload?
        public var workflows: [Atlassian.Jira.WorkflowPayload]?

        public init(statuses: [Atlassian.Jira.StatusPayload]? = nil, workflowScheme: Atlassian.Jira.WorkflowSchemePayload? = nil, workflows: [Atlassian.Jira.WorkflowPayload]? = nil) {
            self.statuses = statuses
            self.workflowScheme = workflowScheme
            self.workflows = workflows
        }
    }
}
