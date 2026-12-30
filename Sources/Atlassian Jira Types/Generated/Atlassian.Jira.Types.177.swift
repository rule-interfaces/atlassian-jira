public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionRules: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: Atlassian.Jira.WorkflowId
        public var conditions: [Atlassian.Jira.AppWorkflowTransitionRule]?
        @Named("postFunctions")
        public var postFunctions: [Atlassian.Jira.AppWorkflowTransitionRule]?
        public var validators: [Atlassian.Jira.AppWorkflowTransitionRule]?

        public init(
            workflowId: Atlassian.Jira.WorkflowId,
            conditions: [Atlassian.Jira.AppWorkflowTransitionRule]? = nil,
            postFunctions: [Atlassian.Jira.AppWorkflowTransitionRule]? = nil,
            validators: [Atlassian.Jira.AppWorkflowTransitionRule]? = nil
        ) {
            self.workflowId = workflowId
            self.conditions = conditions
            self.postFunctions = postFunctions
            self.validators = validators
        }
    }
}
