public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionRulesUpdateErrors: Hashable, Sendable, JSON.Coded {
        @Named("updateResults")
        public var updateResults: [Atlassian.Jira.WorkflowTransitionRulesUpdateErrorDetails]

        public init(updateResults: [Atlassian.Jira.WorkflowTransitionRulesUpdateErrorDetails]) {
            self.updateResults = updateResults
        }
    }
}
