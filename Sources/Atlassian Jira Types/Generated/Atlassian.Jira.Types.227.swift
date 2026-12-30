public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionAnalysis: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var valid: Bool
        public var complexity: Atlassian.Jira.JiraExpressionComplexity?
        public var errors: [Atlassian.Jira.JiraExpressionValidationError]?
        public var type: String?

        public init(expression: String, valid: Bool, complexity: Atlassian.Jira.JiraExpressionComplexity? = nil, errors: [Atlassian.Jira.JiraExpressionValidationError]? = nil, type: String? = nil) {
            self.expression = expression
            self.valid = valid
            self.complexity = complexity
            self.errors = errors
            self.type = type
        }
    }
}
