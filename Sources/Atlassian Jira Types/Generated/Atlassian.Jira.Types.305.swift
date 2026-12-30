public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JExpEvaluateIssuesMeta: Hashable, Sendable, JSON.Coded {
        public var jql: Atlassian.Jira.JExpEvaluateIssuesJqlMetaData?

        public init(jql: Atlassian.Jira.JExpEvaluateIssuesJqlMetaData? = nil) {
            self.jql = jql
        }
    }
}
