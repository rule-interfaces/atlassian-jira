public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionEvaluationMetaData: Hashable, Sendable, JSON.Coded {
        public var complexity: Atlassian.Jira.JiraExpressionsComplexity?
        public var issues: Atlassian.Jira.IssuesMeta?

        public init(complexity: Atlassian.Jira.JiraExpressionsComplexity? = nil, issues: Atlassian.Jira.IssuesMeta? = nil) {
            self.complexity = complexity
            self.issues = issues
        }
    }
}
