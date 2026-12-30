public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionRulesUpdateErrorDetails: Hashable, Sendable, JSON.Coded {
        @Named("ruleUpdateErrors")
        public var ruleUpdateErrors: [String: [String]]
        @Named("updateErrors")
        public var updateErrors: [String]
        @Named("workflowId")
        public var workflowId: Atlassian.Jira.WorkflowId

        public init(ruleUpdateErrors: [String: [String]], updateErrors: [String], workflowId: Atlassian.Jira.WorkflowId) {
            self.ruleUpdateErrors = ruleUpdateErrors
            self.updateErrors = updateErrors
            self.workflowId = workflowId
        }
    }
}
