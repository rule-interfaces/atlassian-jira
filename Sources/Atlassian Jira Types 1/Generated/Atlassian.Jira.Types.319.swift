import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionComplexity: Hashable, Sendable, JSON.Coded {
        @Named("expensiveOperations")
        public var expensiveOperations: String
        public var variables: [String: String]?

        public init(expensiveOperations: String, variables: [String: String]? = nil) {
            self.expensiveOperations = expensiveOperations
            self.variables = variables
        }
    }
}
