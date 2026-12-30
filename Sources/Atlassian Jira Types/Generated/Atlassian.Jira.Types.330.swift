public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRules: Hashable, Sendable, JSON.Coded {
        @Named("conditionsTree")
        public var conditionsTree: Atlassian.Jira.WorkflowCondition?
        @Named("postFunctions")
        public var postFunctions: [Atlassian.Jira.WorkflowTransitionRule]?
        public var validators: [Atlassian.Jira.WorkflowTransitionRule]?

        public init(
            conditionsTree: Atlassian.Jira.WorkflowCondition? = nil,
            postFunctions: [Atlassian.Jira.WorkflowTransitionRule]? = nil,
            validators: [Atlassian.Jira.WorkflowTransitionRule]? = nil
        ) {
            self.conditionsTree = conditionsTree
            self.postFunctions = postFunctions
            self.validators = validators
        }
    }
}
