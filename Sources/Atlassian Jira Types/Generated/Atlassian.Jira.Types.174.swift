public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionRulesDetails: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: Atlassian.Jira.WorkflowId
        @Named("workflowRuleIds")
        public var workflowRuleIds: [String]

        public init(workflowId: Atlassian.Jira.WorkflowId, workflowRuleIds: [String]) {
            self.workflowId = workflowId
            self.workflowRuleIds = workflowRuleIds
        }
    }
}
