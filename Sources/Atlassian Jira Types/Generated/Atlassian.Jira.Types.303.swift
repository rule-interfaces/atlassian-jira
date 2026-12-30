public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionsComplexity: Hashable, Sendable, JSON.Coded {
        public var beans: Atlassian.Jira.JiraExpressionsComplexityValue
        @Named("expensiveOperations")
        public var expensiveOperations: Atlassian.Jira.JiraExpressionsComplexityValue
        @Named("primitiveValues")
        public var primitiveValues: Atlassian.Jira.JiraExpressionsComplexityValue
        public var steps: Atlassian.Jira.JiraExpressionsComplexityValue

        public init(
            beans: Atlassian.Jira.JiraExpressionsComplexityValue,
            expensiveOperations: Atlassian.Jira.JiraExpressionsComplexityValue,
            primitiveValues: Atlassian.Jira.JiraExpressionsComplexityValue,
            steps: Atlassian.Jira.JiraExpressionsComplexityValue
        ) {
            self.beans = beans
            self.expensiveOperations = expensiveOperations
            self.primitiveValues = primitiveValues
            self.steps = steps
        }
    }
}
