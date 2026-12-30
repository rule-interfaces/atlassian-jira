public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JExpEvaluateMetaData: Hashable, Sendable, JSON.Coded {
        public var complexity: Atlassian.Jira.JiraExpressionsComplexity?
        public var issues: Atlassian.Jira.JExpEvaluateIssuesMeta?

        public init(complexity: Atlassian.Jira.JiraExpressionsComplexity? = nil, issues: Atlassian.Jira.JExpEvaluateIssuesMeta? = nil) {
            self.complexity = complexity
            self.issues = issues
        }
    }
}
